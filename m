Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902722;
	b=C/1l5k6VJUn4HhYFWhRYJDUSU14ePC9e36adTunHcSjkEqiq4GnaapZAXXHjfqJolieo
	 0SpgQUFyX09L8c0Kip2rGQ4d+mGpa8gX0631+4+1RFyndJf+gUoYEK7AaGkzwc33YZHXv
	 Bu4En8Wq4SEDTioYL2nfAutP4ummQ9FmwJmMB8nFq9LM9Ew9dVMUutxAmDzzRx9GWaVaN
	 /8jQG1RO4j7r+zWOBkOlTyfXEZFkjVG8IR+cIs0vrHZ6FXzoV3gIYXIcjkvufr5GNq4kz
	 HxWKi2I174/UWcA4AQEyYJwuPTnL/wFHdUCq6bFMp2Y8WoFXK3/akibPspzaCn6LaIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902722;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=JNpckd7KUA2wNDXEHQhsRmGs6pD67TVXLNpUxh55Puc=;
	b=PR05gyq6xIzPZXo8dHL7q3NRmwv1GsMi3RPOHqFY6hooPRZfHb1opP7zksFHs2VRgFXU
	 HOZmRqIfsOa9qClwM58O6jufXn15pqTNaTsFbbYlaaQTddW4ygDHHADAXzVCsdZgDSgzb
	 Y5od31YY7cvzdoHnVb4mrFeRKJBA8qKiaQt0kwX0gR2p/zD9WgvJ13koUDqO6b5GlEwWZ
	 mP0v0kQ4To2AusaJbFRPTSaDXXOtUg8fBB3JECEH83P/wZgI3ypdIUf8rhQzjiBIxCjCO
	 GasVBJsM4L+UwgBrHkkcZ7zmlLsKPQBoEJtYXWcnjV5Gb9+fQvvmE612yL+MkGnkqoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="dopx+T/K";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C8F606A31D;
	Thu, 10 Dec 2026 11:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2C8F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=dopx+T/K
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70751fc32;
	Thu, 10 Dec 2026 19:38:37 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: krzk@kernel.org
Cc: s.nawrocki@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	linusw@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH 2/2] pinctrl: s3c64xx: Remove EINT0 domains on probe failure
Date: Thu, 10 Dec 2026 19:38:33 +0800
Message-ID: <20261210113833.117434-3-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210113833.117434-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210113833.117434-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa25fbf888203a1kunmea708dff8fb7e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZH0tJVk1JS0sdTktDTR1ITFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=dopx+T/K4MLvvw/uK3lYG2ST7D0/dGEqcmT6ow+k9/BUBWfron30RHH9a9MV6tvYannVkVrmjLoRpffcY7krQfB3FSiiuSga0IIa/I5uJ/3oZElXl3szUy14kztvtQ/aTD6vgB1aVKYr7mLBqvS/AF1rRQlLGB3AjAd60wqMGVM=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=JNpckd7KUA2wNDXEHQhsRmGs6pD67TVXLNpUxh55Puc=;
	h=date:mime-version:subject:message-id:from;

If GPIO registration or pinctrl_enable() fails, the EINT0 domains
remain registered with freed per-bank data.

Tie each domain to its host data and dispose of the IRQ mappings
before removing the domain.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: 152a81a0b120 ("pinctrl: samsung: Finish initializing the gpios before registering them")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/pinctrl/samsung/pinctrl-s3c64xx.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/samsung/pinctrl-s3c64xx.c b/drivers/pinctrl/samsung/pinctrl-s3c64xx.c
index eb2d3e9bf9fc..687e51d91dda 100644
--- a/drivers/pinctrl/samsung/pinctrl-s3c64xx.c
+++ b/drivers/pinctrl/samsung/pinctrl-s3c64xx.c
@@ -684,6 +684,18 @@ static const struct irq_domain_ops s3c64xx_eint0_irqd_ops = {
 	.xlate	= irq_domain_xlate_twocell,
 };
 
+static void s3c64xx_eint0_domain_release(struct device *dev, void *res)
+{
+	struct s3c64xx_eint0_domain_data *ddata = res;
+	struct samsung_pin_bank *bank = ddata->bank;
+	unsigned int i;
+
+	for (i = 0; i < fls(bank->eint_mask); i++)
+		irq_dispose_mapping(irq_find_mapping(bank->irq_domain, i));
+
+	irq_domain_remove(bank->irq_domain);
+}
+
 /* list of external wakeup controllers supported */
 static const struct of_device_id s3c64xx_eint0_irq_ids[] = {
 	{ .compatible = "samsung,s3c64xx-wakeup-eint", },
@@ -744,8 +756,8 @@ static int s3c64xx_eint_eint0_init(struct samsung_pinctrl_drv_data *d)
 		mask = bank->eint_mask;
 		nr_eints = fls(mask);
 
-		ddata = devm_kzalloc(dev,
-				sizeof(*ddata) + nr_eints, GFP_KERNEL);
+		ddata = devres_alloc(s3c64xx_eint0_domain_release,
+				     struct_size(ddata, eints, nr_eints), GFP_KERNEL);
 		if (!ddata)
 			return -ENOMEM;
 		ddata->bank = bank;
@@ -753,9 +765,11 @@ static int s3c64xx_eint_eint0_init(struct samsung_pinctrl_drv_data *d)
 		bank->irq_domain = irq_domain_create_linear(bank->fwnode,
 				nr_eints, &s3c64xx_eint0_irqd_ops, ddata);
 		if (!bank->irq_domain) {
+			devres_free(ddata);
 			dev_err(dev, "wkup irq domain add failed\n");
 			return -ENXIO;
 		}
+		devres_add(dev, ddata);
 
 		irq = bank->eint_offset;
 		mask = bank->eint_mask;
