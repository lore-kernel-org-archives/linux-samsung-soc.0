Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815681;
	b=ffdwlHbRNNGw8ul9msgau0/fI/hW2RlET50Yl94mc9S2lx92GafCZ5cce20AhgdmO3ae
	 x5vMgdsHXJn1HWEP+Lo59kW/oiPs1SQei/TAO3wa3Ip8HF9Uhzj0DtmOgFnjNdC7wlKtC
	 SgEMR9pzjoLI4P0ZG2urYVVZpzisQoPA4Qd6muNJ2TYiTWaJ4wvcX64nnma/v4fdm+onR
	 9qFzFUfYSy7Y3i/C9yVJUqHIk/nelvovJnkIGv5IxVl+rL+kcVkpKIQJwA8cgGsviWg4F
	 5zqzIg7fxxQs4kFrDWG3C0r3couOyWwB+JEBSsLyp66Phv34mMimFvkE4L9T6j3Uo2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/RkEwAmYmFAKQeHXhh3TyJLA8qc7Rt7ARODpshcg+F4=;
	b=DJDbUWErTG7G9kpRzJ2J/tdQfHGvyymHkVNO71ECy/Udq3pBbLxjgM9OlJ/zaElNTKfg
	 e3c5spP177BjbsWPaHLydifTQztzZoD+VBgrc1NpftrL0gq/y7dykJRBt/F2vsVyG2Kg4
	 bMs/LyGn+1AapPo+AO/0r/sw+1S0sWeqUREUxZqv/trwdORG7FcdVp788lNBE+02xGKZU
	 KVsRiNG52iMtH/bu6vNuv4Q2N1M+A3fqhOJAI1dYGLjxdh8PLzuRjdPsua5jOvBVVx6rN
	 e2qQ4j6eUZFs53PvEwXGqp6t7fIOsq3jKMgEyIIqYzlLco3nXtS2PpYqhgrXBRrdXDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="u+Ri4i/T";
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D90606A33C
	for <linux-samsung-soc@vger.kernel.org>; Wed,  9 Dec 2026 11:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61D90606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u+Ri4i/T
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso1013043a12.1
        for <linux-samsung-soc@vger.kernel.org>; Wed, 09 Dec 2026 03:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815679; x=1797420479; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/RkEwAmYmFAKQeHXhh3TyJLA8qc7Rt7ARODpshcg+F4=;
        b=u+Ri4i/TSZUKj8FGK3fl1QyIjmPKmtR4SAZRlw2bNrIlw6OvEDNVPyvspZrmb916Kk
         Nr/D8wS34c2QFj7jX1WLIGXWNfjOEgRqToyyCmnHvyxA91RFP2hZLGHWXBqOfHtD2+Xm
         yQ1URowlRq0SicCXfGEMrqF6T+wEXhUHu6YK/PdwJpAgAm7rH1OhTUkxkAGDcdJFA/n/
         3BJ+m/zXrL8EGbR0Q00Q7WODy3yDHIU5cdHy4Nf4hT6QY2KnlwqZ3V4STxBjWbktwDNL
         CyDuh05JiVZbWjB5Ggr4I9dPTk9vZR5RAOVNEONLG39PvMLSrSESGXhAWv68OdOwVrVD
         lj/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815679; x=1797420479;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/RkEwAmYmFAKQeHXhh3TyJLA8qc7Rt7ARODpshcg+F4=;
        b=ZbK/GGcF9jqV4mUeb/54Mcp99J/5p+3SuOP3+ybi85lWSBpL/k8ge5hZyh9h3nPJNI
         +ioqE/FHfEQfNporLjD0/tUH3jmRC2jC3z6fc0/V1EaumB2coumiQhnm/yv1tOsNagKp
         53Uq4wHuBQ1bx7xWjsdrnbKnXIdg8QoVmSulrr5PpwOtiHcn40ON0ASVVvhBr/R6KNwD
         LFp/KF6JjRr2IJTSKpyna6hJYSbd9RVKH2taenvLA1Ku5McJgQrkfzP1C0dnsiDyjOqy
         W6aNnz8ocBUjHJCUu5fk/Rpy89rP9V+a9azAWZmuwWccTzQTvzqb9/LjvBOH6IEBBskj
         8d6g==
X-Forwarded-Encrypted: i=1; AL+hErHZzYIoxoaeUL4YwmbvWlqDfGmQTEGCeGPYCUYQzbQ/D1JgrkAqpX9/jWh8dzd7VhIVtRAPP+zFEltfWUArbiLW8w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFgBDyeHHWnxIelZqFn0sFgfH79ab/YlLyD4cT+Z2yHsx6H6sIN
	iu8SSYnYlEOAOlvTAZeT4p9oggmBb2KMMdCbwAvrgRRVqrAvf9joBMkSCEj7JvNBAXs=
X-Gm-Gg: AZFdTZeO9hKOVnlhwx43VdO+OhAQmIbhfgCigFW+PRBuWPbp3Gd/dSzplhQVVFw99Xv
	JhS5x8jOgTRU3dP1m/NTb7pHlIMCSTeeMIieDd4NRyjtJtOsy66SqXXTraYpUO3pYmAhSDNig6L
	vqwXBjJ2oKlwq/TZLFzS07xH8iDRV832AFZGFLe1MFT+rgRtOlv665+BKxCtxQ328cKR8+5hPt2
	6z4WwZ1FcsX7cInGaPHgH8f3FY4xCGttNlGDufYQXCYVDqZtgZlk8wf+rcH5g605DLemVU5rFOA
	8lWrDN5YFa0kV/DjFYHWa5L91TjDPJ9gIXSCIVV5W9u+1APWLqZHZtupI8Vd1xwVqKqiQYUKe6V
	ZpofydorfFrl2CO1+HQHHwhcSr6fC6Di0wScW15axy+WHiBxaEG57ndPBLBFnmLuRrthS2QypR8
	LclET3nMkIVyyJAv4YzfIPGRO59tNBvLuDShSAA6slOCmKjtqVBcNTSMqq54cZ1sI+BWaYgzCqs
	54KyKqUjnKWwTg5U6iTD7zSwmlJhyLgsclUY/UZiAhgJZKV3OkzaIALZEkzTuwqJ9b5kO5lwoho
	fhhpUHNsQu6logn36ntqmRtNKit39KtJPOHmSIUxZq68XWJfX7CMMVgG3jP7PUJINmOu+hfcCA4
	8HqYCSQqmi5zMZkyj7w==
X-Received: by 2002:a05:6402:5188:b0:6bc:a422:faa8 with SMTP id 4fb4d7f45d1cf-6be6660cd7amr1767760a12.43.1796815678718;
        Wed, 09 Dec 2026 03:27:58 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be69ce4d38sm609876a12.36.2026.12.09.03.27.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:27:58 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 09 Dec 2026 11:27:52 +0000
Subject: [PATCH v2 1/3] phy: samsung: gs101-ufs: terminate pre_pwr_hs
 config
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
Message-Id: <20261209-gs101-ufs-phy-oob-v2-1-ae799b9ac9a5@linaro.org>
References: <20261209-gs101-ufs-phy-oob-v2-0-ae799b9ac9a5@linaro.org>
In-Reply-To: <20261209-gs101-ufs-phy-oob-v2-0-ae799b9ac9a5@linaro.org>
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-hardening@vger.kernel.org, 
 llvm@lists.linux.dev, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

Booting a gs101 platform with KASAN triggers a global-out-of-bounds
read during UFS PHY calibration:

    BUG: KASAN: global-out-of-bounds in
     samsung_ufs_phy_calibrate+0x144/0x530
    Read of size 1 at addr ffff8000825a894d by task (udev-worker)/179
    Call trace:
     kasan_report+0xb0/0x108
     __asan_load1+0x98/0xa0
     samsung_ufs_phy_calibrate+0x144/0x530
     phy_calibrate+0x70/0xc0
     exynos_ufs_pre_pwr_mode+0x280/0x2b0 [ufs_exynos]
     exynos_ufs_pwr_change_notify+0x208/0x2b8 [ufs_exynos]
     ufshcd_change_power_mode+0x58/0xd0
     ufshcd_config_pwr_mode+0xf4/0x1f0
     ufshcd_post_device_init+0x2fc/0x4c8
     ufshcd_init+0x12bc/0x18a0
     ufshcd_pltfrm_init+0x200/0x3d0
     exynos_ufs_probe+0x48/0xa0 [ufs_exynos]
    The buggy address belongs to the variable:
     tensor_gs101_pre_pwr_hs_config+0x2d/0x40

samsung_ufs_phy_calibrate() iterates through each configuration table
with for_each_phy_cfg(), stopping only when cfg->id is 0.
tensor_gs101_pre_pwr_hs_config[] omits the END_UFS_PHY_CFG sentinel,
so the loop reads past the end of the two-element array into adjacent
memory (offset 0x2d is cfg[2].id).

Add the missing END_UFS_PHY_CFG terminator to
tensor_gs101_pre_pwr_hs_config[].

Fixes: c1cf725db106 ("phy: samsung-ufs: ufs: Add support for gs101 UFS phy tuning")
Cc: stable@vger.kernel.org
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/samsung/phy-gs101-ufs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/samsung/phy-gs101-ufs.c b/drivers/phy/samsung/phy-gs101-ufs.c
index a15e1f453f7f..d4af94f3fed4 100644
--- a/drivers/phy/samsung/phy-gs101-ufs.c
+++ b/drivers/phy/samsung/phy-gs101-ufs.c
@@ -98,6 +98,7 @@ static const struct samsung_ufs_phy_cfg tensor_gs101_pre_init_cfg[] = {
 static const struct samsung_ufs_phy_cfg tensor_gs101_pre_pwr_hs_config[] = {
 	PHY_TRSV_REG_CFG_GS101(0x369, 0x11, PWR_MODE_ANY),
 	PHY_TRSV_REG_CFG_GS101(0x246, 0x03, PWR_MODE_ANY),
+	END_UFS_PHY_CFG,
 };
 
 /* Calibration for HS mode series A/B */

-- 
2.56.1.987.g2ec0ab4260-goog

