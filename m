Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902722;
	b=RAHvKP35uZWFU2oLizXBXxYlL2aVzWfOK/kqwmtkKPBjHl2Ri8Cp5ZKYgcoLMz2aT2UT
	 lbOaw9ygi8cfmBFyVEq9SXxhaMgZda9qrSsm8yIDi8a6h/dVTKqk00tU9l0cZ8zKSseTb
	 oOMEZwpA6PK2mTlc70LCp5LP9o5qPM9Jr8MbUBrak3BXYOWbPQ5+G1vE5a4c04Jt5yMcu
	 snSGsgULT6vWq4GXcm50eQz67+TGoecgTFNpJxKKmjfu68ycM1Gc4hVkkd9TFA6ue01w0
	 0HWc60GN/+fsD7OCv+xijOkw3xTywvOMxUEti6bfGtrEEf9tCelKpCaJB+g9ThjOuig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902722;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=zRJlcuvwAiiUaHEGWOdouPK3P2W6dwVcQ0TJwouqRzk=;
	b=p/xPnuRD/yUqgmcCW1D3P4JZm4MP89citRoblTQkX5s4eWtv3Anbojw+GOZrprJy1TXb
	 He4FhdQkTGFBQ158mZLLZtEawHR86iWue8cw455fFMXuiGVZxoQoGNh5LXG+mLcIbJgoF
	 +0evPTYAdh0nV/eGh4dFYMEHMVmwSEdLXNHhu8xuOyozTf2SPkwCD1frfXHNXcc31DfqG
	 C3i7faDcVYfYsSVq+TGaNFOuFqEyHKwNFQ0MT+r71BtO9B8jCh5I281J4N5iIv5T8Ys6V
	 lRZM3AjrcnC5+GvWAgcnl7e9t9MdWb3r3gtxZYIigf+83uOvHJDLc953Q+mOwEtJNIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=gLUplVrN;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A58606A323;
	Thu, 10 Dec 2026 11:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61A58606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=gLUplVrN
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70751f46b;
	Thu, 10 Dec 2026 19:38:36 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: krzk@kernel.org
Cc: s.nawrocki@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	linusw@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH 1/2] pinctrl: samsung: Detach chained IRQ handlers on probe failure
Date: Thu, 10 Dec 2026 19:38:32 +0800
Message-ID: <20261210113833.117434-2-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa25fbf832303a1kunmea708dff8fb7a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaT0tDVklLGB5MGBlKH01NH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=gLUplVrNZpujwjMOzOFya6VsZyBZ7OFCH0A10jhVTtVAgxOscCCdJtudmxAvTBMC2v7wxAEzl7HdRDe0SZMHdMukWEpI0uvWqsRzyrnlKsce0jH8aqhiD5soYBbezqZCT1s98DsUX2a6jCGHWO/glNnwIFTB7QCj7df22KEXn98=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=zRJlcuvwAiiUaHEGWOdouPK3P2W6dwVcQ0TJwouqRzk=;
	h=date:mime-version:subject:message-id:from;

Exynos and S3C64xx install chained handlers before GPIO registration
and pinctrl_enable(). If either step fails, the parent IRQs retain
pointers to freed handler data.

Record the parent IRQs during EINT setup and add the cleanup resource
last so the handlers are detached before their data is freed. Install
the demultiplexers only once their lookup tables are ready.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: 152a81a0b120 ("pinctrl: samsung: Finish initializing the gpios before registering them")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/pinctrl/samsung/pinctrl-exynos.c  | 10 ++--
 drivers/pinctrl/samsung/pinctrl-s3c64xx.c | 16 +++---
 drivers/pinctrl/samsung/pinctrl-samsung.c | 62 +++++++++++++++++++++--
 drivers/pinctrl/samsung/pinctrl-samsung.h |  5 ++
 4 files changed, 74 insertions(+), 19 deletions(-)

diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c b/drivers/pinctrl/samsung/pinctrl-exynos.c
index c45da9f13411..ed79650316c2 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
@@ -830,9 +830,8 @@ __init int exynos_eint_wkup_init(struct samsung_pinctrl_drv_data *d)
 			}
 			weint_data[idx].irq = idx;
 			weint_data[idx].bank = bank;
-			irq_set_chained_handler_and_data(irq,
-							 exynos_irq_eint0_15,
-							 &weint_data[idx]);
+			samsung_eint_set_handler(d, irq, exynos_irq_eint0_15,
+						 &weint_data[idx]);
 		}
 	}
 
@@ -851,9 +850,6 @@ __init int exynos_eint_wkup_init(struct samsung_pinctrl_drv_data *d)
 		return -ENOMEM;
 	muxed_data->nr_banks = muxed_banks;
 
-	irq_set_chained_handler_and_data(irq, exynos_irq_demux_eint16_31,
-					 muxed_data);
-
 	bank = d->pin_banks;
 	idx = 0;
 	for (i = 0; i < d->nr_banks; ++i, ++bank) {
@@ -863,6 +859,8 @@ __init int exynos_eint_wkup_init(struct samsung_pinctrl_drv_data *d)
 		muxed_data->banks[idx++] = bank;
 	}
 
+	samsung_eint_set_handler(d, irq, exynos_irq_demux_eint16_31, muxed_data);
+
 	return 0;
 }
 
diff --git a/drivers/pinctrl/samsung/pinctrl-s3c64xx.c b/drivers/pinctrl/samsung/pinctrl-s3c64xx.c
index 53c895f5d3c0..eb2d3e9bf9fc 100644
--- a/drivers/pinctrl/samsung/pinctrl-s3c64xx.c
+++ b/drivers/pinctrl/samsung/pinctrl-s3c64xx.c
@@ -508,7 +508,7 @@ static int s3c64xx_eint_gpio_init(struct samsung_pinctrl_drv_data *d)
 		data->domains[nr_domains++] = bank->irq_domain;
 	}
 
-	irq_set_chained_handler_and_data(d->irq, s3c64xx_eint_gpio_irq, data);
+	samsung_eint_set_handler(d, d->irq, s3c64xx_eint_gpio_irq, data);
 
 	return 0;
 }
@@ -701,6 +701,7 @@ static int s3c64xx_eint_eint0_init(struct samsung_pinctrl_drv_data *d)
 	struct device_node *np;
 	struct samsung_pin_bank *bank;
 	struct s3c64xx_eint0_data *data;
+	unsigned int irqs[NUM_EINT0_IRQ];
 	unsigned int i;
 
 	for_each_child_of_node(dev->of_node, np) {
@@ -720,18 +721,12 @@ static int s3c64xx_eint_eint0_init(struct samsung_pinctrl_drv_data *d)
 	data->drvdata = d;
 
 	for (i = 0; i < NUM_EINT0_IRQ; ++i) {
-		unsigned int irq;
-
-		irq = irq_of_parse_and_map(eint0_np, i);
-		if (!irq) {
+		irqs[i] = irq_of_parse_and_map(eint0_np, i);
+		if (!irqs[i]) {
 			dev_err(dev, "failed to get wakeup EINT IRQ %d\n", i);
 			of_node_put(eint0_np);
 			return -ENXIO;
 		}
-
-		irq_set_chained_handler_and_data(irq,
-						 s3c64xx_eint0_handlers[i],
-						 data);
 	}
 	of_node_put(eint0_np);
 
@@ -774,6 +769,9 @@ static int s3c64xx_eint_eint0_init(struct samsung_pinctrl_drv_data *d)
 		}
 	}
 
+	for (i = 0; i < NUM_EINT0_IRQ; ++i)
+		samsung_eint_set_handler(d, irqs[i], s3c64xx_eint0_handlers[i], data);
+
 	return 0;
 }
 
diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.c b/drivers/pinctrl/samsung/pinctrl-samsung.c
index 646d3990152f..0fa4ebe4c190 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.c
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.c
@@ -20,10 +20,12 @@
 #include <linux/gpio/driver.h>
 #include <linux/init.h>
 #include <linux/io.h>
+#include <linux/irq.h>
 #include <linux/irqdomain.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
+#include <linux/rcupdate.h>
 #include <linux/seq_file.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
@@ -1253,6 +1255,37 @@ samsung_pinctrl_get_soc_data(struct samsung_pinctrl_drv_data *d,
 	return ctrl;
 }
 
+struct samsung_eint_handlers {
+	unsigned int count;
+	unsigned int irqs[];
+};
+
+void samsung_eint_set_handler(struct samsung_pinctrl_drv_data *d, unsigned int irq,
+			      irq_flow_handler_t handler, void *data)
+{
+	struct samsung_eint_handlers *handlers = d->eint_handlers;
+
+	if (WARN_ON_ONCE(handlers->count >= d->nr_pins))
+		return;
+
+	handlers->irqs[handlers->count++] = irq;
+	irq_set_chained_handler_and_data(irq, handler, data);
+}
+
+static void samsung_eint_release(struct device *dev, void *res)
+{
+	struct samsung_eint_handlers *handlers = res;
+	unsigned int i;
+
+	for (i = 0; i < handlers->count; i++)
+		irq_set_chained_handler(handlers->irqs[i], NULL);
+
+	/* Chained handlers run in hard IRQ context without IRQD_IRQ_INPROGRESS. */
+	synchronize_rcu();
+	for (i = 0; i < handlers->count; i++)
+		irq_set_handler_data(handlers->irqs[i], NULL);
+}
+
 static int samsung_pinctrl_probe(struct platform_device *pdev)
 {
 	struct samsung_pinctrl_drv_data *drvdata;
@@ -1296,10 +1329,31 @@ static int samsung_pinctrl_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_put_banks;
 
-	if (ctrl->eint_gpio_init)
-		ctrl->eint_gpio_init(drvdata);
-	if (ctrl->eint_wkup_init)
-		ctrl->eint_wkup_init(drvdata);
+	if (ctrl->eint_gpio_init || ctrl->eint_wkup_init) {
+		struct samsung_eint_handlers *handlers;
+
+		/* Each parent handles one or more pins. */
+		handlers = devres_alloc(samsung_eint_release,
+					struct_size(handlers, irqs, drvdata->nr_pins),
+					GFP_KERNEL);
+		if (!handlers) {
+			ret = -ENOMEM;
+			goto err_put_banks;
+		}
+		drvdata->eint_handlers = handlers;
+
+		if (ctrl->eint_gpio_init)
+			ctrl->eint_gpio_init(drvdata);
+		if (ctrl->eint_wkup_init)
+			ctrl->eint_wkup_init(drvdata);
+
+		/* Detach the handlers before releasing any of their data. */
+		if (handlers->count)
+			devres_add(dev, handlers);
+		else
+			devres_free(handlers);
+		drvdata->eint_handlers = NULL;
+	}
 
 	if (ctrl->pud_value_init)
 		ctrl->pud_value_init(drvdata);
diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.h b/drivers/pinctrl/samsung/pinctrl-samsung.h
index bb02fb49b2af..eda5f8a00a4a 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.h
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.h
@@ -302,6 +302,7 @@ struct samsung_pin_ctrl {
  *             through samsung_pinctrl_drv_data, not samsung_pin_bank).
  * @dev: device instance representing the controller.
  * @irq: interrpt number used by the controller to notify gpio interrupts.
+ * @eint_handlers: chained interrupt handlers installed during EINT setup.
  * @pclk: optional bus clock if required for accessing registers
  * @ctrl: pin controller instance managed by the driver.
  * @pctl: pin controller descriptor registered with the pinctrl subsystem.
@@ -322,6 +323,7 @@ struct samsung_pinctrl_drv_data {
 	void __iomem			*virt_base;
 	struct device			*dev;
 	int				irq;
+	struct samsung_eint_handlers	*eint_handlers;
 	struct clk			*pclk;
 
 	struct pinctrl_desc		pctl;
@@ -380,6 +382,9 @@ struct samsung_pmx_func {
 	u32			val;
 };
 
+void samsung_eint_set_handler(struct samsung_pinctrl_drv_data *d, unsigned int irq,
+			      irq_flow_handler_t handler, void *data);
+
 /* list of all exported SoC specific data */
 extern const struct samsung_pinctrl_of_match_data artpec8_of_data;
 extern const struct samsung_pinctrl_of_match_data artpec9_of_data;
