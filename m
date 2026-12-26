Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273524;
	b=t2+YBhSn5vK8ADuxP9mT5ck+cE3ljS18cyj8NrEsuVVEeMyKsZW71dCOjkIOIe6bb0vk
	 O825DJouNupFmBn5RwxD4RzMoKWH/KN6dXnE4MafQjyH5XqPdElWg3B6ITgbEHMrjUq/U
	 ga5DPM8yREUm1CYvoBF2Ulhe+YK8I6LIhW9JkxIrGc54Vj9ctC6ohKgJt7Q3uhrsFBwsc
	 igAqXslPlDSh3eHbRJbNKjnMrkjLpP38QW9vG+7rk4idSVTCu7En96G/6ZXt52NvI83gU
	 cRDM8+YWdc2hOtjMcxxyRfhqq805pyngPIWdwkA+DWYqlf8LigwFuSsUSh7wfJHxAFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=OKFRc6ztCSTp6M7OFCT2zIKA8qvTbYUh96bVpwU8qdI=;
	b=4IN5qcV3GYU/kMqAE4G1U9NpVekSVQQKX81lrhanGdGXmvwPvP+zkqe1Nj7jsp2BlXqN
	 w7AxDfMpOQbz0N/5G7KbCrzKRINhxFDnXdVqNgNaI/97/osswM9RtKhFWZ8D3eU99EJTT
	 NVaP/VyFqtaL7qLcgEVirrwCvZABFTBOO7IwcS7y24QdfnWVCrSwSjC89o9RjgnVtOoQD
	 +nA1K3SHhMh2d03I5ABDMLbR2uih7m+z04Fepm1xyU4zbzlxhd2ILucnNQff41kb6vK4X
	 6buUxrATyQYtEiWDjEmTL11hkKplZF1eNwDUGRuotb3u2YJuzeBxO7eELTzAysyQD+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XGevWqL4;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F2B606A338
	for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 08:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F2B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XGevWqL4
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c56b64846dbso732659066b.1
        for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 00:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273522; x=1798878322; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OKFRc6ztCSTp6M7OFCT2zIKA8qvTbYUh96bVpwU8qdI=;
        b=XGevWqL4ss0WNpUHd4oIPInHKlQSAiueGzTuZ39dUAMjNz0b847ste3Xe75isbqpvD
         /omlpDskYsaDz+8PSyXCDDjJYIkHUjlsOqqZ5Ec4P0MPQu6L6J9q1c2IT0FyO1AsXJJx
         ghHuxAW4eMy0zNNnNePLk94/LmR+BUFGQvsC0CEsMifbJTmjx/ynWRnyLJm61WeFq1K7
         gvFithPfzEZ+QypYyrE2O5fqQb5gtOaaEgAkRGjHTDerT7Z7HJLN8wnAEdUzeyF9xkKJ
         YSAe0qKCrhpuilzCwtS1tpjO4bZQSpA5RzqTNHOGy2JC++YzNrTNuP3nUU4VVH/FJn1t
         rT7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273522; x=1798878322;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OKFRc6ztCSTp6M7OFCT2zIKA8qvTbYUh96bVpwU8qdI=;
        b=C87Fbw+m3jNOvv4E6nZHLH+s0JR16adDljOYkCYtWQ+YguGq4neTsVJtLLMsobDMXR
         rnay+3a0L6OWjulET/DIvqAsnqQXEfPU19QmC2cSBow/E2rDbx2HOLQK+GHeXvEp3JCW
         7dOmH7xqjfOvLxA6Sz8s9eWcw8jsXd+J/QAygv/io4TjzWsYb+BiRpSF+XyWfWbcTEZN
         gVuag2I9lVa42LYE9UbCSfTwnTLYX+XoMxIUcjSTGP8W2Fzem5V9hBPNrDl/RjNb3urg
         tM9jwWmMe5bUmVAv3r/t+Qvi3MqyCZl0cNI47z7PkeH2NteeVkOMnh3umJ+6xcEYK06s
         93BQ==
X-Forwarded-Encrypted: i=1; AL+hErHRdnaKDXUA7hNic7k/+BQRsItlNb7NygQDArEt46qKeW6mDR7pxxohZtt546P6YSS/eMGU56wiV+WeFkOkYYa0kw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFzRAgmq8HJ+PnBcP526Eqb8OR5Zoxgxh1UC1mRaCl/EPGKFx6h
	toE57Wvu6UDkXvFK8X0e5xCBKAzI8PMjc1fWLeFlh/ArTDFX9vjXx78cmQHmQUZ51VE=
X-Gm-Gg: AZFdTZeBIaHVhHxIcDYSkbAr3is7WiqkXXMxG7p7xQQxokcN8v5d5r/ksWqOiG4ubmU
	HJ5yjT3701YC2/9tw7lJ4b2st19gYgD9Q2KoMlZAOe5YHageIDNxNVaedu2tPWzNw7R6JqhZXKy
	vzRNQvCTCCjXzIjkdts9Xq4NCc5H50xMGLd9fAAsTMtwfGj6tXhbZGh2RGprczkgCj7Zuz2fFI2
	ReqDP1v8QwAVtJ5gKvv2uYRoNewMNhUY7M9alaBPG/6VE0rDGCme5+5R3TqTmNhTbncJMRX7gQs
	06/hp4J1Qs0LBVmSKblorb93cMC7SFoGhFaBK+jfqTDxJiAfM/7eDvZ8nVEBMPHhfShOtHsCYhw
	M+uNq9HqJRU+Ur/SInHA4KYZT93q+zKjLWJSuNa6goh16X+JYSIVT+AyJjDffXr7K0Q7KZbbXHB
	liRAv0Vyq4il5Tz1YBLj0sVhMCe60MPDneMBrDaAbSSbIdq3FIuH+4eO1Rc0Vv7+aQ98arThtyZ
	y54HthEubz/9BHJyW/mVDueI/e4lEYfUt1DMeIsXndZxoJaERU3h1uOgR/ifbJa/XAFSMIamJ9d
	sEysKXqnzU2YKUV0O/xQNM7RwChWFx2gSOagUh9xgi8jLytnzSOU795AxXQO/9Wm4oYWmu0DBtH
	I0Xt3MDNZTym1wn/MqK6HJQ9cZjwcpB5lxEDP1/DSsy1fQ5svw5Bp+OZUKpLj
X-Received: by 2002:a17:906:9c93:b0:c51:34ae:dd7 with SMTP id a640c23a62f3a-c59e12c0d32mr921874866b.17.1798273521920;
        Sat, 26 Dec 2026 00:25:21 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ddd0sm579293966b.71.2026.12.26.00.25.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:25:20 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:25:10 +0000
Subject: [PATCH v9 1/3] dt-bindings: soc: google: add google,gs101-dtzpc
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
Message-Id: <20261226-b4-gs101-pmu-bindings-v9-1-838d7d490cd5@linaro.org>
References: <20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org>
In-Reply-To: <20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, Ulf Hansson <ulfh@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

The Exynos Distributed TrustZone Protection Control (D_TZPC) provides
an interface to the protection bits that are included in the TrustZone
design in a secure system. It configures each area of the memory as
secure or non-secure.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/soc/google/google,gs101-dtzpc.yaml    | 42 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 43 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml b/Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml
new file mode 100644
index 000000000000..263d04af4e06
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml
@@ -0,0 +1,42 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/google/google,gs101-dtzpc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Samsung Exynos Distributed TrustZone Protection Control
+
+description:
+  Distributed TrustZone Protection Control (D_TZPC) provides an interface to the
+  protection bits that are included in the TrustZone design in a secure system.
+  It configures each area of the memory as secure or non-secure.
+
+maintainers:
+  - André Draszik <andre.draszik@linaro.org>
+
+properties:
+  compatible:
+    const: google,gs101-dtzpc
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/google,gs101.h>
+
+    dtzpc@11010000 {
+        compatible = "google,gs101-dtzpc";
+        reg = <0x11010000 0x10000>;
+        clocks = <&cmu_hsi0 CLK_GOUT_HSI0_D_TZPC_HSI0_PCLK>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 89e33ec33fda..5e5417a48d0b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11614,6 +11614,7 @@ C:	irc://irc.oftc.net/pixel6-kernel-dev
 F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
 F:	Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
 F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
+F:	Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
 F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
 F:	arch/arm64/boot/dts/exynos/google/

-- 
2.98.0.rc2.307.g244b56dba8-goog

