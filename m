Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627575;
	b=RfbWC4t5z1bA3AGdsPQrzlofepHm+Q/MgPaFe1UBe3KugsAC4LqA+3xASTLR1syGaDOi
	 PIpqm1Izl/L8Ib2N/XboRLUYfkzu8CgOWV/j+VBZwU6GvKecRBeekSyJJ2y5/uVYIU7gb
	 qzktsqgUqjX5DKUdx5Ouvn+/6GDtN3zRFBO4zS07S5nuehwsn0mVtDlkOZG751dM0dV+A
	 Tpja1MUnilMtorcRB/rbXQCi8AIMElm816oMugVpQRjRFB4IGIEp2bvwJ8S6loYni8bRz
	 IzmKMydbvsz7J+OLHrHZadp2kRWlYgXrHrFXRgh6iaP6FEOcNXAqkhA/dYgKocSABqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=W2WXHEGmrhyR8GghDMU++Jbi8lxzBlPZJ/KkLmvgooc=;
	b=Z6Q+ezJAVZEZQULwufsUeCti5HB4kuCcx53gcc1EX5EsFAhueE5xUiqfynNze47sNB7E
	 /+ruaZbZhpVYTVV6LOXF9D0KtVko+vBWqv4FqauAO3rWrAAN8z+6UdOVhTUoPZXa6kMyX
	 JmnQjK8uzJou7YwEe7GShqXyK+xBnQh3nhw3Mkqm/yDYUCUW5pn7xkk+XCe3x+rK1IEof
	 gx/Uh8cvQpDOMLkrT9cQuROd8hMHoo4xKEudLrhtYibW6YtYSQhUJXaHcVFEjSuBT1ALn
	 jGQU/VFhHPnpT10dbtO3rlL/P61+0KReb7GMACXie8APUMOHo1p01kLMbuQFVnsR5/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w8G4nQy8;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B0E606A692
	for <linux-samsung-soc@vger.kernel.org>; Wed, 30 Dec 2026 10:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16B0E606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w8G4nQy8
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c598e30a5a8so1004167466b.2
        for <linux-samsung-soc@vger.kernel.org>; Wed, 30 Dec 2026 02:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627573; x=1799232373; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2WXHEGmrhyR8GghDMU++Jbi8lxzBlPZJ/KkLmvgooc=;
        b=w8G4nQy8Wrj6QHNsbqafUreOX/5MpaYt/nFDxVq0lNO+fl2RgBFVn4FdZ4vdr6bO0a
         Jo/5qPdgr2uJInDl5r11CjeJlii18OB9zHs/aGILt2cyvotCm8z7nyRIjUTWNodkqd5B
         w2LmKgu0y0VwsRnqkc1BW5uvuOvmPti2QjYiN0cXLsM9BlqNGpfk/7LOhKFn2dUwg4Pu
         N+HYk8CqK7DpXFbAfUM9vf/9afN+pw7XqMOzg9A+J8UDwRHt105QmfNx6F9iDvA1b6Aq
         5PhMmLlj0E10jp4Tl5mNz2ZOf5Pf7LghR25BXyigDI+79u2H1MiCNQk1kW4FGrUcA11+
         v5rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627573; x=1799232373;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2WXHEGmrhyR8GghDMU++Jbi8lxzBlPZJ/KkLmvgooc=;
        b=EKAEp/GItcF88ej0lLgDuzeJYyeao7GhGA75/SCPWss74wmUU478U2NK4/qSNNiL9H
         Uy5HBWSkl1vJRPu0EFo1i4KSbg6jkJtVOyWKTC3RJLbM2kipOG20mAoJ83wHYWIV3OaF
         AmKtI1mAdzPFz8e8VSciQEEH9p0UFJFhzHP2SDNRAYi1tk3hBN1/uPOuyvUUEsuJEP+O
         Co6k2MRI2lo91lgekhtwWxd1CLozzLjtAxXLPRbpKh6w4WsTgl2KCD3i9hd3ZkS6iCWx
         Ex4qZwiTnNJdorGE1AbxV5Mpj+oWmrLpP3kco8KYKHU4lBiNyN5+eyjm5ujFk0AWwVhc
         7ldg==
X-Forwarded-Encrypted: i=1; AL+hErGD4TTYRP/RQjZyhBFHif75zDtqfGM2eApNo3hmwb8PM2qrtpUY5aj2T5w5r/akrOsUTChEQcf4uMYD3cMtOz31gg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHvn5YZz06iytENPzJdxLrH7USqGX8QUPm7j7+EPNrI7eYBtDPn
	rEnbysIshFyU4PgAZ5QZc/9WgzvA/GbNZcaVUmhs7+Dg+/D9GZDV8oVPyD80gjkNeS1IwF/9ADx
	uhMI/tbI=
X-Gm-Gg: AZFdTZfLPpaw1+aL2p0EIyjUfl/siuIi/JVA0V6SRE32Ywoj07t5lRnAW3GUxvoomwy
	dOXV3+5RXvqmHF7Xo2Z8Sd2Yb8B1VwJaSbR5FeevtXb2NPMNUUgvpFCRuq0ITW8eIO9jKX+ji2H
	vb4rlSuYfHEU8uTkOJVXhDrf5ZiaC9+60LhNdOkPQ+4NFCORSGcDp2F17ofdAE1646Ah97Jw6Oz
	ZHS3SkGL+fqFTFQdbFGHkhh+habfMCxYDrS01ZggjyDFYe8VIRm6ok+WQTdz+aoUy+EdVkWbIgQ
	W6mFd6Uvwsle8cladNZWbLlDvjViPHiRRVyvOyTTtMyhHCmFUq3Cg3xJh0vthoJYIIt7hSoqTfj
	tkXjZwcALU3H9L8i1oC9lHli4XtqBK7y6t0Ezr/3dNjNx44So+P7wR48uyHeiawxqrLd4WXqufl
	+dySvgx90wyaj3mYtjl88u/nlMZGmfkoYwjpXMLlMAl0rkOV06u69QAhzt/vsAsPxyh8I4hfFV6
	cO93qhZKQIj1D0sEHx5gl7va0Xnxbw4G1fWsOaVAIHxMALCKIhrfpL3y2L+CJPDtOBswAD/qT52
	ysa0zXVKrBc+9jLRe44u1VlHgfE34kPB2wiRo5wWC+0/BIPj4hYKfnde783QAZ2RsVsjEU+Ceop
	TtonmfzAhENRs719xPXqvffhI7OTT2pXoibFn8EE8qg3sRT6te34DTugtE5Q8
X-Received: by 2002:a17:906:478f:b0:c53:6d61:66a4 with SMTP id a640c23a62f3a-c59ea82e66fmr1570665466b.39.1798627573558;
        Wed, 30 Dec 2026 02:46:13 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:12 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:10 +0000
Subject: [PATCH v10 9/9] pmdomain: samsung: add support for google,gs101-pd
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
Message-Id: <20261230-gs101-pd-v10-9-634993bf6c3e@linaro.org>
References: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
In-Reply-To: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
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
 devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2

Now that parent-PMU regmap lookup, driver removal, DTZPC SMC
save/restore, and optional domain-supply regulator control are in
place, wire up Google GS101 power domains.

On GS101, power domain local power configuration and status use a
single bit (BIT(0)), registers are accessed via the parent PMU's
regmap, and DTZPC SMC calls use offset 0x0204 from the access
controller base address.

Add gs101_cfg and the google,gs101-pd match table entry.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 8fcabced3243..0724f14a9169 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -10,6 +10,7 @@
 // based power domain support is included.
 
 #include <linux/arm-smccc.h>
+#include <linux/bits.h>
 #include <linux/container_of.h>
 #include <linux/delay.h>
 #include <linux/err.h>
@@ -259,8 +260,17 @@ static const struct exynos_pm_domain_config exynos5433_cfg = {
 	.local_pwr_cfg		= 0xf,
 };
 
+static const struct exynos_pm_domain_config gs101_cfg = {
+	.local_pwr_cfg		= BIT(0),
+	.smc_offset		= 0x0204,
+	.use_parent_regmap	= true,
+};
+
 static const struct of_device_id exynos_pm_domain_of_match[] = {
 	{
+		.compatible = "google,gs101-pd",
+		.data = &gs101_cfg,
+	}, {
 		.compatible = "samsung,exynos4210-pd",
 		.data = &exynos4210_cfg,
 	}, {

-- 
2.98.0.rc2.307.g244b56dba8-goog

