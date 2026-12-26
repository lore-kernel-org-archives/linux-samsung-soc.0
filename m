Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285806;
	b=FsLKHk+pyC0GOZsHSIwH88ArUBBJHpzmSEGkdx4P1H9XeoWt/98LrZnihopI066y2jlK
	 4qy2gDcntu0WQs418PrT7dzmNjdrDea7Spw3WIqLOWUcktuZ/eKFuqsgCgADeBXYSMsA+
	 o+L/pw5q/G1Vp6JsD9xa9spxc44N+CU4jqEhsMiGdVxpmxnACWfnYoM1Hb17oTYFpGkhS
	 rU2EnTe19fQxQ0EwYjEF5z+UoxEoPnUPIo0PJovWOowHq1j4/qOc1UYan6g0VaXK64YPr
	 NT2VksrG0spgdfwcQK0WPLqfSpBz/9OLuRUv5zyeSIM+6Dmi4oNz57QUBO5QndVjwag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285806;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mV/jXrTSnpYulHKrVWGx8haomR8Z1o0TTeQHZiMVk8Q=;
	b=PRCOrIkFeXsk6TgqcxYn4AL6lcWK/LJ6uZiwKkkENYngcOzusKF3bRphwfvnTWkCs6p8
	 Y1lCJN6dbaHfrBpO1EZLcD25yCI614qDI3ytrqyepto8LKhqWZsuDoBFPEaKQx63k/6Jt
	 4WvnxoMFnOwrJBLhjooU09ppulqQo67mdduZfWeVuhWOGhy3k0juMLyBgRNl7nwIX/6tf
	 H8hOqvQmeka9Fs/L78sUR4pQJFLA/i9yYh5O1jaN5qrGWc2MEfFIFbICjyNdkXigANkmT
	 yGLZo/JF6RETcoJUrKGWCcXj7rJ6Q8AOj5OjBpxVQXl5Sb9TM/U320s76hhwJshnlfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iV/7v1BZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B37606A6A7;
	Sat, 26 Dec 2026 11:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iV/7v1BZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285806;
	b=FUsZ8eoo3dSo0EK4rlcX7EdCU8i0AYeUFrj7wdXyxw7fG8dfAK2VAMErd1nHD9uRwNgP
	 gGlNsJ28jhw6dM+3RunQVHtHC6rkrV/uyBQMNIR1RbVs7cP8I29UL8xjZtWVG99gG0DLQ
	 9rmAAkLtfd28q29brWlvc5fmLPPxkkTlmmvz18I2USFXbgQ5lUsSGeoQiump/FyOTHJeN
	 9SWL02YfJM1IlHbtD4QtPA5eOpdz0ZtjOQAza8oonrCp0pjibNyEfKztmdGGV4h/GWJqv
	 Vy3N3zOklCoE2rXS7WStQcggYyTmpbUCPKs/RnSjNbodhoH7qkh85SF0WLNWsSZTOQA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285806;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mV/jXrTSnpYulHKrVWGx8haomR8Z1o0TTeQHZiMVk8Q=;
	b=rHqdebtDthGzMPMUJhfGv5UnfT3PS99gAXlsO2uPrUWQaHycnqRO0fCn3KQDfyijn4l0
	 By2TvU2KytjwgOvsOUZGaUydx51Wj+md86TeCtGdfYUDzfdGwPFAmO29A6lR+MgXH00Lw
	 tq6kGo2pZuNvEz11Ylhf1hAPqX7Y0M42f448nTVmM37m79+WjYcmVkX/WKiaizm44FB9r
	 DmPXVa42uZNRjUtyWB7FlICZGWBxNlTakn76Y3903NM7/P/kr8OhxcAhJaDWyp2xWxzbU
	 YpflKLGrN7fuy/d53BfEQ6sU/q3NTUmfpuJvCxWvzKyaXfZ1x0xTYMDjz6GyucljnQw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 58F231F000E8;
	Sat, 26 Dec 2026 11:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285806;
	bh=mV/jXrTSnpYulHKrVWGx8haomR8Z1o0TTeQHZiMVk8Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iV/7v1BZxzoUnxwsFCSluniqMQi4zrr+lV1LeZnU2TdyWwxGUA/ZyXXhcSnW032AF
	 B2x+oHifydrK5gGuuc5tPHaSiLz0NtNWCLdh3ouJd5bK6otPgvaFCE8PyCnD461vq9
	 dk5jy+yx3hGn3Q1FXGSK7RcJiD9Qj9XSbF3drw5BBHduF2HKJG+6wr0QUxd22n/+f9
	 M9WtJf6lctIP3LI2ChHqJkBRhoMGVWLgUrRL3HM96aZmxOrlHdFhHsxpNgFJ2blv3c
	 c/Y9a4CZYxpqGQ93jc8YXTXdWQYG82BHSIevcmSnoRjOi1KqgiKl5WDCQI1Y65TYP0
	 YGwUTBBOHtKPA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D8A3857C9B;
	Sat, 26 Dec 2026 11:50:04 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:50:04 +0000
Subject: [PATCH v5 2/5] phy: samsung-usb2: Serialize power callbacks with a
 mutex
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
Message-Id: <20261226-phy-samsung-usb2-exynos7420-hsic-v5-2-e116e4d745e1@gmail.com>
References: <20261226-phy-samsung-usb2-exynos7420-hsic-v5-0-e116e4d745e1@gmail.com>
In-Reply-To: <20261226-phy-samsung-usb2-exynos7420-hsic-v5-0-e116e4d745e1@gmail.com>
To: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 vkoul@kernel.org, peter.griffin@linaro.org, s.nawrocki@samsung.com
Cc: m.szyprowski@samsung.com, linux-arm-kernel@lists.infradead.org, 
 neil.armstrong@linaro.org, linux-kernel@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 alim.akhtar@samsung.com, linux-phy@lists.infradead.org, mani@kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285802; l=2747;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=p3ed43CDDubuuM4znLHt1xZLfJWIIJZCWgXitlbQRok=;
 b=6UP45Yiqf4JjfzxIpPAU/hfYBT/awCRL7sQgcVLxM+ZuhAaoIGDZIpZCSwNT4txtkTqZwB5Kg
 aysbAlpTCpQByA65GPLuZj0OpPZDunEwKS32Ca9VMpD7OvjR/xBvOBC
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

PHY instances share registers, so power sequences need serialization
across instances. The generic PHY core invokes these callbacks in
sleepable context and the driver already prepares clocks and enables
regulators there. Use a mutex to let a PHY sleep while its signals
settle without allowing another instance to change the registers.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/phy/samsung/phy-samsung-usb2.c | 12 ++++++------
 drivers/phy/samsung/phy-samsung-usb2.h |  5 +++--
 2 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/drivers/phy/samsung/phy-samsung-usb2.c b/drivers/phy/samsung/phy-samsung-usb2.c
index 307d33a..1d2d364 100644
--- a/drivers/phy/samsung/phy-samsung-usb2.c
+++ b/drivers/phy/samsung/phy-samsung-usb2.c
@@ -12,7 +12,7 @@
 #include <linux/of.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
-#include <linux/spinlock.h>
+#include <linux/mutex.h>
 #include "phy-samsung-usb2.h"
 
 static int samsung_usb2_phy_power_on(struct phy *phy)
@@ -37,9 +37,9 @@ static int samsung_usb2_phy_power_on(struct phy *phy)
 	if (ret)
 		goto err_instance_clk;
 	if (inst->cfg->power_on) {
-		spin_lock(&drv->lock);
+		mutex_lock(&drv->lock);
 		ret = inst->cfg->power_on(inst);
-		spin_unlock(&drv->lock);
+		mutex_unlock(&drv->lock);
 		if (ret)
 			goto err_power_on;
 	}
@@ -66,9 +66,9 @@ static int samsung_usb2_phy_power_off(struct phy *phy)
 	dev_dbg(drv->dev, "Request to power_off \"%s\" usb phy\n",
 		inst->cfg->label);
 	if (inst->cfg->power_off) {
-		spin_lock(&drv->lock);
+		mutex_lock(&drv->lock);
 		ret = inst->cfg->power_off(inst);
-		spin_unlock(&drv->lock);
+		mutex_unlock(&drv->lock);
 		if (ret)
 			return ret;
 	}
@@ -162,7 +162,7 @@ static int samsung_usb2_phy_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	dev_set_drvdata(dev, drv);
-	spin_lock_init(&drv->lock);
+	mutex_init(&drv->lock);
 
 	drv->cfg = cfg;
 	drv->dev = dev;
diff --git a/drivers/phy/samsung/phy-samsung-usb2.h b/drivers/phy/samsung/phy-samsung-usb2.h
index ebaf43b..e5d8832 100644
--- a/drivers/phy/samsung/phy-samsung-usb2.h
+++ b/drivers/phy/samsung/phy-samsung-usb2.h
@@ -13,7 +13,7 @@
 #include <linux/phy/phy.h>
 #include <linux/device.h>
 #include <linux/regmap.h>
-#include <linux/spinlock.h>
+#include <linux/mutex.h>
 #include <linux/regulator/consumer.h>
 
 #define KHZ 1000
@@ -42,7 +42,8 @@ struct samsung_usb2_phy_driver {
 	void __iomem *reg_phy;
 	struct regmap *reg_pmu;
 	struct regmap *reg_sys;
-	spinlock_t lock;
+	/* Serialize PHY register sequences shared by all instances. */
+	struct mutex lock;
 	struct samsung_usb2_phy_instance instances[];
 };
 

-- 
2.98.0


