Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797883742;
	b=IqKCwImUve2Bxaiokb7OrQk8z8IhjlOTbCMzVZ6Jqa3CRhsdCLn1JrsD9QdF/kmhJrBo
	 /oyUf9JCqYPlZStTlgczSwsbFFIGD7nc3p1hDINILQPW5njPQA9L7pZ106NilAyXjzRK1
	 Z9dHzB+DqJaetYjCAQyGQ+LeUFzoehdenCKysjXwgRrugWkY6UNYOGyofnCbpQfwor7Yq
	 Uw8DIBGO7LH6N4pYrYBqqnPYtBXmpGhfhsAGsNTzOPO6jQUoUyyRDNVFAckFzb62LDLLr
	 9E60AQK7Y91TIGjZvRyg+qILhdkqcVitH8w6Tp4n6sQwPnoKMZ+NGfhhiICUF41ZgkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883742;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=m4fbS+XrM+flGbpLqBnG3w2xIuxiR9WbcvqACkmHtsI=;
	b=Z6SaFW4AlqZcXeIIRy0coxNDAyy+kMA+lB+scNURcPKwSlz5SmKCiM7CyzsIxVDMbvtu
	 VQ6bryQVhAnftlgcewPbWqSiJLr7kD5BhG/3Mc9WKH+guGoFte3OngmQzesSkU7tOFZ3c
	 FWFZOiGOa1C4PbVQR6IxEMKtIBMgd0DJqEplFU939vzqq3eqWCj7z/SNTlfiADs1P7XeD
	 QND6LSmXIZVQek39RbwKaeuPpSngYtZ3SHhMof7fDKMcD2IHRdz4muCC9/1c0zDIPjNdx
	 4dfRo060v8U9mVwjagArT0PViWXnkgbf6JXFCB1wK8yie8M3boldkheeCZv/PeTk8Mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ffr2t5f5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58880606A337;
	Mon, 21 Dec 2026 20:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ffr2t5f5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797883742;
	b=r979bLh4S3Xc/SDSqJTEiZtI2f8FI5xekCagZKiUxuHDaI26Ngm3h9q3Kc8MzczghQ7E
	 EYokPb/FiGziHCUQRr4nJxOIptgSLdH1+fKADkxLaOrxwNk54+5Zv50Lg06bSXHtv880f
	 AgbCPKgQDeMtjgHPIxmU5LuL4fuPGzE6Xz22PI3e8XbhsPMOQgfodcMmbJIpddgZLpKOf
	 U21eQxkhFs99m1dKQjq3O3tjQ3iGZ7uhncZYlcq9EZz6Qmw3YgURO+E/SDjfYaY9lV9x+
	 8P4m3XRsOVoLR6Rx2KxlEVch2D5goZC+ymyMna+A/tP/v5O3M19P0CJNTYBc4z6G1mA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797883742;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=m4fbS+XrM+flGbpLqBnG3w2xIuxiR9WbcvqACkmHtsI=;
	b=pSTR4NNtuDq3TSruvHEUmDF3uarMG3P7hIDHJiFrVuNguzMK/dXj3JfcxFhjfCa1gQGy
	 3cSTtVhNpHWVJPEa0m5+I30HV67wL/4CL9u2i/KkuHYGii//FV0inAYZOvzS2B3misRs5
	 dBSmqFuxyJ/1l6+8E0hxp3J/81Zx2Rw5bMYCCZ/gzLMX3+H+5IrmC6LqAvx0wa2R/r529
	 ltRBcWNTvepDGkPFKRKIwvIPLl8iZr21W92cN9divQSzFpLhLSvfll96GXoV0u4pReYxu
	 J37gMtB8PMymMKNpZjrGyMPbWg0asPWgEOWzraHnv6HPSlTZUiVTjsjyGMdQxK/kpiA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 98A311F000DC;
	Mon, 21 Dec 2026 20:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883742;
	bh=m4fbS+XrM+flGbpLqBnG3w2xIuxiR9WbcvqACkmHtsI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ffr2t5f5TpnPMM+vl9kv5H2Abu+aGMyUxagiNNYtNhKLhYYAeq2jCzMF7clsWEOCh
	 uuNEtTOT52IGnCqoJykiGn86u1MdlGtKb42Tt5ilM6sQDoqaVeqFSFbdOmFRh/P/y9
	 w6dxJCDFGQZbZhAaOS1y7m/km4ogoDLcAfoGHMkabwr3/v7/Fn0VPP0q17I9UR/Kbd
	 7+Y7qs0msl9EJBCk5h6owGn3rVebjfa1dQwzinZZ8SluiSZC1m4nBl/zYqA1ZLRUFn
	 Yp8aoGr+99sDnYCSwCTycEN/ZE1OihRZDQE6XKi1jLcKniq6T30QENhIlQMYhwtP2c
	 HdECXXeLD0H3Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 22C2456443;
	Mon, 21 Dec 2026 20:09:01 +0000 (UTC)
From: Aiden Isik via B4 Relay <devnull+aidenisik.member.fsf.org@kernel.org>
Date: Mon, 21 Dec 2026 20:08:57 +0000
Subject: [PATCH v4 3/5] dt-bindings: arm: samsung: Add lucky7 board binding
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-for-next-lucky7-v4-3-53db140646c2@member.fsf.org>
References: <20261221-for-next-lucky7-v4-0-53db140646c2@member.fsf.org>
In-Reply-To: <20261221-for-next-lucky7-v4-0-53db140646c2@member.fsf.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Aiden Isik <aidenisik@member.fsf.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1082;
 i=aidenisik@member.fsf.org; h=from:subject:message-id;
 bh=KIVHw/Pac2ZkO5MO3vGvaO+9RycAxkMdDX+jqkR4vMg=;
 b=owEBiQJ2/ZANAwAIAUknAbLEetfrAcsmYgBrKYdbHeGB5gm6gEgSYyoGkv18tPk/urhG5yhrl
 EYrWcn5sgOJAk8EAAEIADkWIQSDy8UkXGpc3JNbEaVJJwGyxHrX6wUCaymHWxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQSScBssR61+sbJQ//fC6TokShHcwaIeX3DWuDguHJ7IpwX/E
 FWIst9RuJy6N8kdI/V7A47HyH29mzONslkJma2fVGyNOxGzSmoZBqvy6P5uvaBbcYeeSLWQHvnW
 wzC6KFTJr6XKSKAoHDLvNOI7d8xrKLIRNIxRkhE1yYEIsCy+WqvREwfIaH3oECPR1/F7SokhYCH
 qLMZncqSxaSHR+eYoELuC6N1nfcHI7WTXFRIA1MhEwERKSoIfztMLlRC727dU+d3rlHYYzdLGJz
 GOsNJV2RWvWiEeip5ZYV56mpJ24KFdvjUHUMMdO6/iIsT5bqP9UyROZf6HAkznAQAOXtQS9q0Zt
 kdDtcqsc5VCRdoeB+Zsq3b3l1Aw1xd/nRJLf8qIWgSn6X4cgL6tLUhV1nx37XfQKJrB3Tb8z+eI
 r1jh1wGOyIZa5BnWzhGEzDPm2V2SlzurfbfqDYjzsWj4OYMnlrhjTaUH9EiITRUwskOuCbjRpXq
 Q14I7zbGzqwtFKIwlceYXVs4q1l2HlluGhRK8RTA4wUKPxsmDkIGWW8C0afABV8swNq0mlWwe+1
 wTbQTy7S3Vsh5uplMmKH6PDTRKSX/ZaJNBY1jO5SdRTTlzmk6e5+Fs3U5FHMfrgnSk4ZQ2/6G94
 mXalf3WCy/ImHL7wY7jJQy0T70q5Ozj4lBW4X8/CgkiYhUTGn9nI=
X-Developer-Key: i=aidenisik@member.fsf.org; a=openpgp;
 fpr=83CBC5245C6A5CDC935B11A5492701B2C47AD7EB
X-Endpoint-Received: by B4 Relay for aidenisik@member.fsf.org/default with
 auth_id=956
X-Original-From: Aiden Isik <aidenisik@member.fsf.org>
Reply-To: aidenisik@member.fsf.org
Content-Transfer-Encoding: 7bit

From: Aiden Isik <aidenisik@member.fsf.org>

Add device tree binding for the Samsung Galaxy Watch FE (SM-R861/SM-R866)
board, based on the Exynos5515 SoC.

Signed-off-by: Aiden Isik <aidenisik@member.fsf.org>
---
 Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml b/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml
index db19a686f490..4c5d95f97e71 100644
--- a/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml
+++ b/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml
@@ -207,6 +207,12 @@ properties:
               - samsung,tm2e                    # Samsung TM2E
           - const: samsung,exynos5433
 
+      - description: Exynos5515 based boards
+        items:
+          - enum:
+              - samsung,lucky7                  # Samsung Galaxy Watch FE (SM-R861/SM-R866)
+          - const: samsung,exynos5515
+
       - description: Exynos7 based boards
         items:
           - enum:

-- 
2.55.0


