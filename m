Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304337;
	b=3cAXHh1lp/JHb4JU6t6YmzRZAa4RFk9g3Q7qeYQYLfjsL+8wy+sJykQ444MACRvHrA4t
	 aleRS4ZsknwlTTEW7eDBiGCCCrsq/0j9KwNTAvzmQqjbuDlXMggN46TYWvX9e6k+8jYbM
	 jYKS8uzzKNcTrP5MfOUP2DbeZn3DOoN1wb0U9SowQeIw4h/DVXNYu0F7sGi5nCYVw30/m
	 499lDhursXb6Xw0eyWM/jNI9wT5mnTZ11nyFagKuZQ4hQjhLUQXM4bPb04xwsGAXAG9HX
	 oWBEe4YDbjS9HNKnfvCEHImvuDvF3Dm5l1pcf3iqHFY2hlqYZGkn7JO14eFUNSg3P6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v6tktwa3QXSSX9i6/Hi7iAEDt4nAbdnJa+EYvYmhEU4=;
	b=2g6ZB7kO/A+Eqn5ueLtpUEswutmeAu7wGlpcbT/sQZo3sH2JbVR6WyQ+dRWhXlcRWIsq
	 kJ0LrX7IVtcaq68IdSxytSXjr/iue1ZLt8ecvK4MbPb4Wiavk17LDaMDz4kCNtKYEL6x1
	 k0xQFZP6pm3G062LeJMs4EOMkIKKOa5dyeaKiN2QVn6aXIhRRr33nML4JMN7rCvI3sxnx
	 gVg8avd0Se5UC+HCRW7wZFXx6n9fh0wuZTQfgT7JrPmHRkRgQb7rHqBowp4cOA3ZUTwWM
	 x5IelSDxR9K4siq7NriZdEFY0rI9K7DfFVmeMW0Z3HK57Wo65Q/NBtoykThKwgn8GoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GwZ95ySy;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF7C606A32A
	for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 16:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF7C606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GwZ95ySy
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-56226c4b58aso9144941cf.2
        for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 08:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304336; x=1798909136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v6tktwa3QXSSX9i6/Hi7iAEDt4nAbdnJa+EYvYmhEU4=;
        b=GwZ95ySyKGqY8TI58GmWBCAwXyyzttvbdhsVQmBX9IrWkO946tk8SE8RL/0IUVP3dF
         /v1vPw6I7otUk2roMngOQrYR8bYRcVZ4d8bHEFzEzN5JlBcb4/P3E5+V9mMS90Bo5wTr
         p8s8s2IZ2WMlVVh5jimDHaiZhGKlbZG+pyJmIqvMzqIoCYby9zfo6N1V12wXqpVrY1Tc
         p92AUy7moVdvV/a3DqnqXdo4wwArVPbL/YcCIRa/giubRQ6U82SnmQnrIYUnlCUOb0BP
         pOwQhriUs/hKYJXdoxAw/GFgQuZSRrXDB+OzppJXgF+QIPwSx/nwXX4vXH2h+zgA8Coq
         dFqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304336; x=1798909136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v6tktwa3QXSSX9i6/Hi7iAEDt4nAbdnJa+EYvYmhEU4=;
        b=cH3L987ydiPlzg3IVFp7mSdRyUeYANXcoVUnIY1XjuqjGrpVTnCcNiBzfKnEA3cD/9
         Bwckia77LbBvelHyk8/xB9d0jPUV93F9hpZALzq3XKBWjaFxqGrnoaNVDjR1i0n4WNDv
         4TJ9a5xgXQeqrlaQ0YiMwz+QyXNR9Ae7CQQ87rCTvuAjbmlkQumMCkELpS0y+LcwrDcn
         BVPqJQ73/g8uyCnYKCHhZEfTLzguJnn1IyHKvbhcfVblX1/QwGg1yAQDRBT40F/YkQo9
         kH1WRYCe5H67PeeWVqsTHDKm/E8IqiwWXWfaE7WNJwF69Ld9XA31CCNVOmvCdSb54kXK
         j7Rw==
X-Forwarded-Encrypted: i=1; AL+hErHXSOLEV4Nl+x4D6pwbI1+olo9aLhKo6wqbkolU79mt2+Zoqxhx1jLGUtwhJFH88Gs78q/KXebBCjBo2MrPTB7LRg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHiVhyFQ7zrRY17EOZkHkcKKsauyku8xJmOsPEbSElHrhAkMFlC
	H0/ri+UQhP2+AJhxlr7ySocE23ZpxpOy5ZLMEYSNIoeomwxIeqtjfIZI
X-Gm-Gg: AZFdTZdyEx803vXkFF1E7zI+hQIlxE7Q2OmTcbkvboEvi52+O6OFM6Qt6WJv5j1tBNk
	JiDGwf7K6bX7aZlTGa71ldzNvhbST8RQRVANBoauwYxL3zVNBIBfIofn+UhUTMlXPRf7xWBK1KW
	IF2d3tb+oDPAKbjNwibH+o1ol+6nO+xECeRcnxa+AVniKj3t1yybFHqmJK9TUnGlIrhCS3RZH/j
	ZhEikw9TI6//MnErR6aaJ2nzsj0GBtuGSsM884vnx3BYISCX7KaOzI62hb6kaeratEBa9w8OQym
	UqsMcFgyrTfOwoDOb0r5A58mwomoOqdNTHus0lBq449rTsOCJmr2FfohinqxZj88XDZjUYspxGr
	ahwtMHfCk8M9OgDdGWx2w/6CU24S+2SBH3sMTfbX3wpK2Y3jZZZM2dlTfJXBl6H+o55yjUR8Lks
	GJ8myYu7hsMwj4E6BBfhviNWMMTB8tRmRwiin/boR8qGHx2FupP8PAhZaX5Ga8xgGiX5eh/Lnnn
	RNFwus7CYKOgrokMtb9+xlxYN/eJHac/OtLn/1pCzO+U2iZ0zoFHUiLnIjKrO5hOIfQKqRzYF0q
	2WORqJTzwfP0ulTbAq5a2eH1BXnVUNLy7ZQwqYLryPDlw1zFNvtGvRtctYqxGYzvv9MejYPdZU5
	jTSYvC3/TBa4kfNXaMIWm6dA0Hng/1bAlH5PTrkAZ9KOvzth9t8N7NASn3zDx2OUKuw33gEy15o
	LpViVZE/JX8dAfdmDom4XyWdxF1ooOOCdyQicO8tKHJ+yvre2Pwa2YbA==
X-Received: by 2002:a05:622a:8d0e:b0:560:7de8:3364 with SMTP id d75a77b69052e-5608f54489emr206333411cf.75.1798304335908;
        Sat, 26 Dec 2026 08:58:55 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:55 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arjun Talekar <arjun22talekar@gmail.com>
Subject: [PATCH 3/5] pinctrl: samsung: Allow banks with fixed wakeup interrupt numbers
Date: Sat, 26 Dec 2026 11:58:39 -0500
Message-ID: <20261226165841.95848-4-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226165841.95848-1-trijalsaha2012@gmail.com>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The number of a wakeup interrupt selects its bit in the wakeup mask
registers of the PMU. The driver gets the numbers by counting the pins of
all banks with wakeup interrupts, in the order in which the pin controllers
probe. This is right for gs101, whose two controllers with wakeup
interrupts are numbered in this order.

On zumapro (Google Tensor G4) the numbers have gaps and do not follow the
order of the controllers. Counted numbers select the wrong mask bits there,
so pins like the wakeup request of the modem cannot wake up the system. Add
a flag to struct exynos_irq_chip that makes the driver take the numbers
from the bank data, and use the so far unused eint_num field for them.

Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (zuma)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/pinctrl/samsung/pinctrl-exynos.c  | 7 +++++--
 drivers/pinctrl/samsung/pinctrl-samsung.c | 1 +
 drivers/pinctrl/samsung/pinctrl-samsung.h | 4 ++--
 3 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c b/drivers/pinctrl/samsung/pinctrl-exynos.c
index 6b8ee7c3905d..5e75564861f4 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
@@ -41,6 +41,7 @@ struct exynos_irq_chip {
 	u32 eint_pend;
 	u32 eint_num_wakeup_reg;
 	u32 eint_wake_mask_reg;
+	bool eint_fixed_num;
 	void (*set_eint_wakeup_mask)(struct samsung_pinctrl_drv_data *drvdata,
 				     struct exynos_irq_chip *irq_chip);
 };
@@ -728,8 +729,10 @@ __init int exynos_eint_wkup_init(struct samsung_pinctrl_drv_data *d)
 			return -ENXIO;
 		}
 
-		bank->eint_num = eint_num;
-		eint_num = eint_num + bank->nr_pins;
+		if (!irq_chip->eint_fixed_num) {
+			bank->eint_num = eint_num;
+			eint_num = eint_num + bank->nr_pins;
+		}
 
 		if (!fwnode_property_present(bank->fwnode, "interrupts")) {
 			bank->eint_type = EINT_TYPE_WKUP_MUX;
diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.c b/drivers/pinctrl/samsung/pinctrl-samsung.c
index 0094b7350b98..05d7abd75af2 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.c
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.c
@@ -1165,6 +1165,7 @@ samsung_pinctrl_get_soc_data(struct samsung_pinctrl_drv_data *d,
 		bank->eint_type = bdata->eint_type;
 		bank->eint_mask = bdata->eint_mask;
 		bank->eint_offset = bdata->eint_offset;
+		bank->eint_num = bdata->eint_num;
 		bank->eint_con_offset = bdata->eint_con_offset;
 		bank->eint_mask_offset = bdata->eint_mask_offset;
 		bank->eint_pend_offset = bdata->eint_pend_offset;
diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.h b/drivers/pinctrl/samsung/pinctrl-samsung.h
index 5390c6d1d7a5..0a8c51c3ff8f 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.h
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.h
@@ -141,7 +141,7 @@ struct samsung_pin_bank_type {
  * @eint_type: type of the external interrupt supported by the bank.
  * @eint_mask: bit mask of pins which support EINT function.
  * @eint_offset: SoC-specific EINT register or interrupt offset of bank.
- * @eint_num: total number of eint pins.
+ * @eint_num: number of the first wakeup interrupt of the bank.
  * @eint_con_offset: ExynosAuto SoC-specific EINT control register offset of bank.
  * @eint_mask_offset: ExynosAuto SoC-specific EINT mask register offset of bank.
  * @eint_pend_offset: ExynosAuto SoC-specific EINT pend register offset of bank.
@@ -176,7 +176,7 @@ struct samsung_pin_bank_data {
  * @eint_type: type of the external interrupt supported by the bank.
  * @eint_mask: bit mask of pins which support EINT function.
  * @eint_offset: SoC-specific EINT register or interrupt offset of bank.
- * @eint_num: total number of eint pins.
+ * @eint_num: number of the first wakeup interrupt of the bank.
  * @eint_con_offset: ExynosAuto SoC-specific EINT register or interrupt offset of bank.
  * @eint_mask_offset: ExynosAuto SoC-specific EINT mask register offset of bank.
  * @eint_pend_offset: ExynosAuto SoC-specific EINT pend register offset of bank.
-- 
2.98.0

