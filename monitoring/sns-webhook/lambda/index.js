import { SNSClient, PublishCommand } from "@aws-sdk/client-sns";

const sns = new SNSClient({ region: "eu-west-1" });
const topicArn = process.env.SNS_TOPIC_ARN;

export const handler = async (event) => {
  try {
    // API Gateway might send JSON string or object
    const body = typeof event.body === "string" ? JSON.parse(event.body) : event.body || {};
    const title = body.title || "Grafana Alert";
    const status = body.status || "unknown";

    const message = `Grafana Alert: ${title}\nStatus: ${status}\nDetails:\n${JSON.stringify(body, null, 2)}`;

    await sns.send(new PublishCommand({
      TopicArn: topicArn,
      Message: message,
      Subject: `Grafana Alert: ${title}`
    }));

    return { statusCode: 200, body: JSON.stringify({ result: "Alert sent to SNS" }) };
  } catch (error) {
    console.error("Error:", error);
    return { statusCode: 500, body: JSON.stringify({ error: error.message }) };
  }
};
