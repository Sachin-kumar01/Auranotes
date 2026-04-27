class AiService
  include HTTParty
  base_uri "https://api.openai.com/v1/chat/completions"

  def self.generate_note(prompt)
    response = post(
      "",
      headers: {
        "Authorization" => "Bearer #{ENV['OPENAI_API_KEY']}",
        "Content-Type" => "application/json"
      },
      body: {
        model: "gpt-4o-mini",
        messages: [
          { role: "user", content: prompt }
        ]
      }.to_json
    )

    response["choices"][0]["message"]["content"]
  end
end