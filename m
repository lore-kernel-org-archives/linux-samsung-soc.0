Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273745;
	b=cdt+r7Fno8jloll1gLEg+0RMwVX7bgJeHy4nKqPkZknA6dxnfRY7lsDXc2a3+7Dzmu8a
	 li6TAI6GD4KVWX7wsiYFxIG81d7/eTN6qYL0MLnoVpvZQBjKRkHQeXjyg0TQ9MWItNCs9
	 NgAGRFJi4VOEdy032guz3Rkyxw1TKktmtBlbO38FYe2EACkZTidjolRM966nObgcNhFMc
	 6YjJWNW8xibDWY6jn9SuCZ3QHskL2CW7s92sTj7a5jF8n1NKaIN7uzi+fnGZD45tu0f17
	 1UeIpIz5jTH5Wn3CTjCLKWgnPlj2ZlgLzExj4g5Yn8JGstfruGBm5QjtGLDFBW8qwNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=PkDP/50EXhJzGT6VKEvH6jwSjkpbOQ/E9unL2oyvPio=;
	b=e3bjJFv7IDMjPJN/GlrWMIwjUwX+XwDChHCQ593JeMudkENXiSbKolcMixXjEk5QnHT2
	 WgNV/jLlpil/g4cRBv2z/SNCuV+usMwPrriKawbvuovRySgu9gSUkVrg+IA7nLRzY9lkE
	 xFN1YMuOeKSnEc81y2NZxDrWyvC+rsTmxcQWru1znkK99LqNEqtTcOuo5WexV2/tyf2z8
	 0+lrcGQZXY4C7AIyBKNSeDLZB59QXWFN7hoWrBWfgYfM8ZyLM9zVknmrv1PjccLMIeYt5
	 SPY6wgCcpe4x0jZggF3a5i8x4905uBtzAyIYGeH4mxfQcL9ySbs87M69OfkcOzsaqpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OIMcytNV;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240DF606A339
	for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 08:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 240DF606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OIMcytNV
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso4315744a12.1
        for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 00:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273743; x=1798878543; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PkDP/50EXhJzGT6VKEvH6jwSjkpbOQ/E9unL2oyvPio=;
        b=OIMcytNVtc9/tj9D2rI2DzLvocROINELGyW6at3ryiQOPk9Prek26s3xc2ByPeow4L
         CA7IKW+vo5JAeACiAQGxU9lsgfPMJ+SV2/1xSGOxGP+i2SZrii7a/m+nvlBp8eu315Vw
         O4Y3e9wRk8cde0psjdV1Ml/WaYkDDxN5fAOtlLqxuCBHRT71+H8rF7GC10ZS3xypQxED
         KgiqYzTZazYkhdEdUKCAGK3ASbPmmWz4LkfBRmGoIlm6v8ZK+ARB1TK95SG2ypiKChou
         YTJNAsxn7VXGntvIA7uH3eXxdCsHChHdC5yF2u1yFofRq5vioIklGXpJK6pyI0sbLVM2
         pMtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273743; x=1798878543;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PkDP/50EXhJzGT6VKEvH6jwSjkpbOQ/E9unL2oyvPio=;
        b=HSAdBqktbz5TVq9M4d+P/SsRPu9plA/y9OkTEK7RQGqDL6bmjl9qqW4v6A1XEK9dQu
         ZSH15Sxk6a/mdAm9gkRvPl7TkUZKUs4cJ95LAAg7XGTKcMsO7VnlVmHA8FeUixS4pHN2
         s8CSKKFcwFVcCBOVnS/465yDN4j1Fzu/8QA1VruIqOqMg5JHEbFryuQVTO8a0S/Noj+u
         zpB7pnSSl/soDegCHIs0RNuD1AbXOhP7mGOzlbHDpwr7UcPRkWqGnow0J3S38nMaqNPW
         6rRvs3SzU545RqLow+25yF94V/PsY+GfFtx0TxvVQKzfA0KRBRei2OBBj/aIFIKMPywe
         X0Fw==
X-Forwarded-Encrypted: i=1; AL+hErH/SOIRCeuf22l36N3HeDx0j27GsCMwC/yMsRmW5IlfJM/Yl7utq8vzrlIgMwhismfcWoc2B/eInTLDPbE1Tfvf/A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEoYiorOML+xhP81vkRqmVojBoAiOqo7qm8tk3fMZTdTQMu9z8p
	Uh42JoUgtFRmkZWTDbrTr+OtkwGYFtSzBkgi3j+TdXDD7eOhdGJPT0tQLikehOVQi/U=
X-Gm-Gg: AZFdTZeqDE8+BFhbY2+1HRGZFUwNVscZMS1B5lDQo2a5jBn5F04KcSVz0qdbWqdVa7P
	YcBzON/absGuP1M3Rs7ab8UuyLjItHScx41GSFS/eGKBzeSyyYB/8bLtPG9cFfFJJgkzenH3/Bx
	xvihr+aYc1w4Mr2jfCQUkeb8gMvY0DgC8u95ERDT06e9mgJW4l6i5qILFf28naCNTc7dfM6BQko
	aD8Kv+qvhyO1b7P+bOiHUkFVBYZMOUxza/QqzqC5KtTcZBI8bscrl7OoiGePdWY09/hVTJsNO+H
	6xgq6F1v26m8K58AwDv9g8kc18rHYtGcdptGnoqTQXzr+4vD/vI1uIdQ5yzDhHe0Fmlm/JDkAmE
	esxgJO5qRjj3M/bINcVZeoTP9+KVH5liWKMwyVuSC//Io5Py1+S+22LC4ikQsy1hf0GT67tMIu3
	fP87SmnogS6f40T19HBu3Q8gN2Aaelbvhaun5yRirJqO3q7Fra+8B7LZGwFr8btW/HNqttdtHG3
	+P+xLoppW7cLenCpjOpAT8xqmavF9SBEyjNO+R62ZChJqx5AaiUCy0BW1WwMelWC6B5S40tHfXB
	3mxRhovUkk6vfyKM/uxhmDhtVsLUne5Uhyb9UC9yoBrb9N8+PnnAT7wXpd7mvjlWhG/rY3JcQT4
	KNmP+myGXKeRp58VSUKjU8OWbxD+ezwibAmbnEc0=
X-Received: by 2002:a05:6402:3552:b0:6c6:547a:1393 with SMTP id 4fb4d7f45d1cf-6d2fed37cabmr8739129a12.14.1798273743646;
        Sat, 26 Dec 2026 00:29:03 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:02 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:28:54 +0000
Subject: [PATCH v9 1/9] dt-bindings: power: samsung: add google,gs101-pd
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-gs101-pd-v9-1-82aed26e3e52@linaro.org>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
In-Reply-To: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
To: Ulf Hansson <ulfh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Add support for the Google GS101 version of the Exynos power domains. A
new compatible is needed because register fields have changed and
because power domain operations involve interfacing with the TrustZone
protection control on newer Exynos SoCs.

Power domains can also have a power supply linked to them, so add
optional support for that as well. It is believed that all (existing)
platforms could benefit from this, so it is not limited to
google,gs101-pd.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../devicetree/bindings/power/pd-samsung.yaml      | 37 ++++++++++++++++++++--
 1 file changed, 34 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/power/pd-samsung.yaml b/Documentation/devicetree/bindings/power/pd-samsung.yaml
index 9c2c51133457..f0f018d8602d 100644
--- a/Documentation/devicetree/bindings/power/pd-samsung.yaml
+++ b/Documentation/devicetree/bindings/power/pd-samsung.yaml
@@ -13,12 +13,10 @@ description: |+
   Exynos processors include support for multiple power domains which are used
   to gate power to one or more peripherals on the processor.
 
-allOf:
-  - $ref: power-domain.yaml#
-
 properties:
   compatible:
     enum:
+      - google,gs101-pd
       - samsung,exynos4210-pd
       - samsung,exynos5433-pd
 
@@ -33,6 +31,9 @@ properties:
     deprecated: true
     maxItems: 1
 
+  domain-supply:
+    description: domain regulator supply.
+
   label:
     description:
       Human readable string with domain name. Will be visible in userspace
@@ -44,11 +45,31 @@ properties:
   power-domains:
     maxItems: 1
 
+  samsung,dtzpc:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the Distributed TrustZone Protection Control (DTZPC) node
+      associated with this power domain. TrustZone configuration is lost across
+      power domain off/on cycles, so EL3 firmware must be informed of the
+      associated DTZPC instance to save and restore its state.
+
 required:
   - compatible
   - "#power-domain-cells"
   - reg
 
+allOf:
+  - $ref: power-domain.yaml#
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: google,gs101-pd
+    then:
+      properties:
+        samsung,dtzpc: false
+
 unevaluatedProperties: false
 
 examples:
@@ -66,3 +87,13 @@ examples:
         #power-domain-cells = <0>;
         label = "MFC";
     };
+
+  - |
+    power-domain@2080 {
+        compatible = "google,gs101-pd";
+        reg = <0x2080 0x80>;
+        #power-domain-cells = <0>;
+        label = "hsi0";
+        domain-supply = <&ldo7m>;
+        samsung,dtzpc = <&dtzpc_hsi0>;
+    };

-- 
2.98.0.rc2.307.g244b56dba8-goog

