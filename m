Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859665;
	b=YGoVOYMt14P4TMZQRBRm/XIGTnRpLxLZALVcAH8lcY4ncSCPwcvquJ7Tfl9pA0bTYW0u
	 UxYyFznlYxX6yr9ZWENGXDyeL5OqPoZLKPvofSz0D65n8qZQCdcUZHtZtKngEQzp+jeIY
	 Fbu7ZXhSPBJjPi88WAyych/oRpVVhaaYMVCGKE4evyZupr/wPOeQCxywwhSLokJY9l29Y
	 WYNNVjWGE1rt4v72gDcwXtIQAN5/HzK06ZXQPAjhvYjHhCPgu6O83HnIco059u3kFqnA+
	 SQjWrlxUUxPNRe+fguOd2VQEj/JTlSJ3vGgfXWndVGV+TiaNOCGfplpHv2bYaXIxtrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859665;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pphthEkNT95oIeJxjhuwwL3D6uj/qLwaEv4pu6dOa0I=;
	b=lGjBwDOWwKw0OZGI98O9WHt+ELbet0lbVpHstDTO0Pqu+DEtUwl1k1xSD7F1EPqtDyD9
	 OwRNyU8MSWLrhl8CNEniR1mPCBomBM2uSWuIWybZ4eAiz9Q0JozrQ5hcQFq6xHJEqzlSt
	 L5pJQsLnVGx4EefepR2Mo9EskIflvEwXN4iUHIGobHhbiU7eUIzBZvd6hIkjXPHH8tVN9
	 IJrfdvQSoA2yIH7/SaFm8JVpioR49xMcXxEkJs3cOjEJo/ep8F+2YZFqTuU+e6sUkF/Sx
	 UMtY+bLI45jtrkwS8sYYRfH8OOBLE4ZGHrpYhcGrZt0tOwNDVGKWXHhj9TvZwd+LYkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOJg+CQu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9553B606A6B4;
	Mon, 21 Dec 2026 13:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOJg+CQu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797859665;
	b=2vwshXUE8Ut7yUgUl8wca8JegzJsV9WBlqNolbZTcnm4quslhlsyJS+3GRZBzSXzZP2m
	 Qvf1J3Kqo2eslJkH/u+a67EZQUGBvPq+EXZx2KZOK8iQj+VXANI9UsCt0yI0MdNGAazk2
	 EIB5/DyLqId8qrUy5brQKf679M0NFApPlJquj6Nf9ZptI7JmZ2/KDrffE9OaKuZ7MecBY
	 1m6kOho8JiL8IWmhNxgoUQKF4RJuJN2Hm1+oFgPEN0cvqV6QH8sE9DFrOnC6WOcWI1lwf
	 t6wOGVdQV/D/WR5E34F6gaqgFG7ZsxQAKJ7Qufa04GfzOJccyv8pMT4Rsawz6Z2+Ktg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797859665;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pphthEkNT95oIeJxjhuwwL3D6uj/qLwaEv4pu6dOa0I=;
	b=E7+7Xkrz1flAwK1lzl1268AI9huR5XNsSxnisyHHrZE4DNZ8Dk/Z1r2nJNRlJerO2Wi7
	 CpL7QhZaXgqPzqn/EJpTvUj77X9tAwwONrPvULUe8RNFfIsxj0A7jnP+5uZysGa3RC+7v
	 mSqxkF+xuhCcBuipjCJ+Bi13qbOw6USqCY0JWyYovo73LRNU3txwGrd180XaGPS6yostW
	 g31nPP9hxh8bXVms1Bcq0E2A+T6BqZor0pKh0bHqaGCIHIlFv2+o/AyslMjPcyGkAcBFo
	 2+XC/JlRvIV3INIhr1dgmzAZuT8ScTErwhwv817wGYFmqFkFRqk3IXiuy4S9gaAs32w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CAD251F008B3;
	Mon, 21 Dec 2026 13:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859665;
	bh=pphthEkNT95oIeJxjhuwwL3D6uj/qLwaEv4pu6dOa0I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iOJg+CQujORKEkV0yzKS6hDkqOKKsYaGOlmcJgzq3vqIThSk8U3J2c9yZjz58dzgW
	 HNwz652ewSZ6k134cIOtJupantZZ5vYe1Uw1UVN7DcZxkKD5k65KJc2jUvMHuqV3Yy
	 0hTFbIHEejwulf7QiyuMexqJdoW+QGXnqx10EvxcrlQ1OGZtFnLoKdYyNcgmQUAwjS
	 buzi5nATvzrR4mtBy861hpvfKWEN31RBe8pHVY9gS16Ic7EY/OAEsmDSkXF9HDHRqp
	 HVnaNX2ql6gPPyebMUD3UJMyUHYS4Qsu7CfOpURS9VL1U+Jgex4heIq8ZXpFxyEcyH
	 H9w82QigFh3cA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5A8E9562A6;
	Mon, 21 Dec 2026 13:27:43 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 13:27:43 +0000
Subject: [PATCH v4 2/5] phy: samsung-usb2: Serialize power callbacks with a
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
Message-Id: <20261221-phy-samsung-usb2-exynos7420-hsic-v4-2-322e6107aad7@gmail.com>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v4-0-322e6107aad7@gmail.com>
In-Reply-To: <20261221-phy-samsung-usb2-exynos7420-hsic-v4-0-322e6107aad7@gmail.com>
To: robh@kernel.org, s.nawrocki@samsung.com, krzk+dt@kernel.org, 
 vkoul@kernel.org, conor+dt@kernel.org, peter.griffin@linaro.org
Cc: linux-kernel@vger.kernel.org, alim.akhtar@samsung.com, 
 m.szyprowski@samsung.com, mani@kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 neil.armstrong@linaro.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859661; l=2747;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=HRYxxx+dKuIt3exwHRD09YfNotxyDZegoA6QAxxflkQ=;
 b=UroLt6Fk+V3VO/+kT8tMPvDO8TH0M2STx8fxKDi1eltJ1tRtK+v3tAqpN1r+gB4AIm0/9Y2or
 mgguEoJiE93Be8FMbhoVfIFK/iNOCrYlMPhFAeOFa0aYH5ggWJXXjCA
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
2.56.1


