Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757840;
	b=Gp5WUX0Onk0byw7LVTJF0bQQ+KPowR3uvPAVofZGJci+HkeHj14b3llObqcuHU/JysEL
	 TopC3X9AHo53UcVZJkXjwAu0t6ihWpMg1xPBGtPBPPfvn73Uppdl948idstKJpAunfJqa
	 oV8K+KoXcprNsL59rIcyPYzJwmSOjpiboYq3/8Iv4uJrvA+rPyBkvvQwVoAR0x3Llk0WJ
	 WgtPVJ7cNLDncmq8NrGWtcPxm3IfxY7JxUBsI6b8o7n4XEWxdivV3isNtOk7TRNaK6VAs
	 +AN3LenB573TkKLY/GxsKVER+yBuvbziHi0W/aPpXZ4md4KFEyoEVBx+N0FRRapcRpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757840;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TNjyZfSiqQ2jgZoR/Wx7ERUJqnUj3FkH2vdFa9wvNcA=;
	b=gg6VsdK1O35vPMmA7yAtaMKthCXR7/2ychB2F0qnhEbIeYU0tzNeGcYd4fqcOnQmPZ25
	 Ez2m6WQf0LKqxXsUW+lXyaR7YucufRjrTmdpmhSn1hi7izXcnBnPJLIREHCk1uKVli8dt
	 8JxxzVdld9XDLgN0b3eghEAfdO6Wq/0kbCPRLplAN9VGZ6oC0Jotkzc1GSnp3p67zeXgi
	 tTT57BEqUPOXFSdAlmJyM1jjP1fxUxNozZ5L4PHYoXzsUotb/Io+Gg5v7i+rM/3zI90FZ
	 ay2eCN/+iqoy4CmSZfeY6tp663+m8y2uXbaU11CvwHbx052sLMOc8FiAIq/insenkgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j+buN7/6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC96F606A31A;
	Sun, 20 Dec 2026 09:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+buN7/6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757840;
	b=TUGAZSLnBsfBMxmK3Zk4KE3VkPzoj5ujHBco+0U6NMQZHt+L2mELn1NSlCSPhQQk+Vhi
	 v6ZSiliZnVWFSSJh0FCeYkKUWd8Wz9u+a++84l8/MwmGdsQPGlGY9bsZ7iBnRR9udQFpp
	 3lIZM9odpGIDscgOWoTrpzaZwHVbKBbH2aqnbIsZvkPbZ/mWGvvnD2IfHh+zVwNHpAuog
	 LGR/JZKezCrcvwoKpxhKrC2asFDfQoL1B9FwT+agxC+Rxk0SIjNfrD7bjd95hQzNOaqK6
	 RALwKmTd+iUlhKbnYELN7xsbM+cROgul4Fr7Sv/MV9T5az3FPWwxUDRlDLJSpBqc/+Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757840;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TNjyZfSiqQ2jgZoR/Wx7ERUJqnUj3FkH2vdFa9wvNcA=;
	b=gd9zDka9eBZIG3R6k1e/o5HrqI7rEARvmqPYssfGj22A18YND+a1PlnAPsqTpniOJl0S
	 qvQPcLAZv3nXXptVH50gqikKhufXSrZJxwKQ+ARWsTibaW/CGwiCHdCtxY4dN7A55YCVx
	 k47P+hgZ9oTHGXNQjgQeM1gQTHMmj+A1Gq76+r1aMNrrXCbP4hIsSfL6xd4/33bLtRYoB
	 QO1/2cErdCRdGcfoZbp0D1gAa6KI5D4JglY4TmiIOM5RTln0pbeZypWpPHEcFEaN5fLC0
	 MXCREHbX7Mby7u83r3xB34Dclu5Ml985mhIANVYgox46keOiMDsHH+2WTgoeHtOlp8g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F33511F000DA;
	Sun, 20 Dec 2026 09:10:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757840;
	bh=TNjyZfSiqQ2jgZoR/Wx7ERUJqnUj3FkH2vdFa9wvNcA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=j+buN7/6TcnuAUdynDAzeHOKu43scCkYqlAR4exX+yDNHkK3YK1N6moyD/rVv2jcq
	 Pv/1qD3HH1ID6++j0347OEj8CLh+4jd9XGeoSEaAQeDMuF0onEoITN/3XcCCoZ5sRO
	 TlQoVDNtwVGtlBURJeUKGnxYALFnlH/QI+/5Y8giow7GU0BVDrAXRChXM9nQ+VhsJJ
	 5PIP+yUUooXvEF+6gR74hqDCegn+45TUqkZ9uDlYMplRvgSmZ4LVR6n5ybm0tKTv6L
	 si63qRxNzDsaxWXOtgZ7DEHjVKIDrmIYtOnX/A5JhonGO4L7437Hw4syjQiz4Vlqbw
	 S5ftfL0vgucnw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7CE1755C14;
	Sun, 20 Dec 2026 09:10:39 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 09:10:38 +0000
Subject: [PATCH 1/2] regulator: dt-bindings: Describe Samsung S2MPB02
 regulators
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
Message-Id: <20261220-regulator-s2mpb02-v1-1-5159300e96fa@gmail.com>
References: <20261220-regulator-s2mpb02-v1-0-5159300e96fa@gmail.com>
In-Reply-To: <20261220-regulator-s2mpb02-v1-0-5159300e96fa@gmail.com>
To: lgirdwood@gmail.com, robh@kernel.org, krzk+dt@kernel.org, 
 broonie@kernel.org, conor+dt@kernel.org, andre.draszik@linaro.org
Cc: devicetree@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757837; l=2718;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=FT5/Yk/AD33vNRfis62tPWzmYh2q46Yl7+jKA+kyJYw=;
 b=Qc4DAtkSW0meI+P+Q8baBIeH/4rABE8TSNfO7hiXng5uy2XaGrpMijkkyLLoFk+/tRowSFYb2
 2dyU/2tRprkCQ/9ry5voYjANsd0aPTPYLX/SmsQIsvA91O9V9oCdOkt
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Describe BUCK1, BUCK2 and the eighteen LDOs of the S2MPB02 companion
PMIC under a single I2C node. Other functions including BB1 share the
same address and are outside this initial regulator binding.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 .../bindings/regulator/samsung,s2mpb02.yaml        | 75 ++++++++++++++++++++++
 1 file changed, 75 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/samsung,s2mpb02.yaml b/Documentation/devicetree/bindings/regulator/samsung,s2mpb02.yaml
new file mode 100644
index 0000000..c364a74
--- /dev/null
+++ b/Documentation/devicetree/bindings/regulator/samsung,s2mpb02.yaml
@@ -0,0 +1,75 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/regulator/samsung,s2mpb02.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Samsung S2MPB02 Power Management IC regulators
+
+maintainers:
+  - Jiang Tianyou <jiangtianyou189@gmail.com>
+
+description:
+  The S2MPB02 is an I2C-controlled companion PMIC. This binding describes
+  its two buck converters (BUCK1-BUCK2) and eighteen LDOs (LDO1-LDO18).
+  The buck-boost converter (BB1) and other functions share the PMIC's
+  I2C address and are currently outside the scope of this binding.
+
+properties:
+  compatible:
+    const: samsung,s2mpb02
+
+  reg:
+    maxItems: 1
+
+  regulators:
+    type: object
+    additionalProperties: false
+
+    patternProperties:
+      "^buck[12]$":
+        type: object
+        $ref: regulator.yaml#
+        unevaluatedProperties: false
+        description:
+          Properties for a single buck regulator.
+
+      "^ldo([1-9]|1[0-8])$":
+        type: object
+        $ref: regulator.yaml#
+        unevaluatedProperties: false
+        description:
+          Properties for a single LDO regulator.
+
+required:
+  - compatible
+  - reg
+  - regulators
+
+additionalProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        pmic@59 {
+            compatible = "samsung,s2mpb02";
+            reg = <0x59>;
+
+            regulators {
+                buck2 {
+                    regulator-name = "s2mpb02-buck2";
+                    regulator-min-microvolt = <1000000>;
+                    regulator-max-microvolt = <1200000>;
+                };
+
+                ldo1 {
+                    regulator-name = "s2mpb02-ldo1";
+                    regulator-min-microvolt = <1800000>;
+                    regulator-max-microvolt = <1800000>;
+                };
+            };
+        };
+    };

-- 
2.56.1


