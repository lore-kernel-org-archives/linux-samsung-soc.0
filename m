Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661290;
	b=o2dqhjQWRaA43IBtgWqtD0xURHgz+6RBh6n2yDTlXp0MeMlc+88D0IJVc2P8IdUkJHUm
	 w2iFSn9jhuj6RZ21nAdrZg8enoyLmV9kFbTlJmPprNEpIejx7gxY9aV9lho2eYP2Z+7cG
	 9UOP5k00bUIWAQj/K6nV+ORcvT5/iUC/gzOyNnCFcU8PCZhyut7HnolgbbHyAfDn1bFit
	 XUVCHG/Rt3y4sNDvUFuW6rBoHyNJdE1WYIyh1qhCw5n31VYjCP3Ub0LfjWMbxlcoWxYIy
	 8OYzgFOydQzy5WbXWxXWEopMWkATno1HWS83fONTGgX4euuQQML0DWvib9aUhFA1KEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ANQnqLYJ6lwx/Vvls3e8zREVISpmmRaynlBj8G2fGcQ=;
	b=1RXVE85lsCa11IRBtQCvz1lWmGdfB/bP8Zi/o2g+4/3X1BHoeTlidXNRjVfyoIgI6K2W
	 jAcG8dn6CLSP8fOOdoHWMRh7zMvrXuxlFT/X9kWKlMEwESvEa8tXKKpQtnUaCtpOazwZO
	 BIh+Hao0RBc0K8trU7tqo9qtWFvW9llQIeCLToUF5ybMidIO4cWAN3EkVtPVwL9+DSUvR
	 QWq8H5lT3rlkpwwwLzVdHbDknVxfIIxSJxRrQk9EgmB9D/j5bHwPoZsqmdhkaNyEqfHFQ
	 rBxf1HKtayP1np9L+tf7qb+dHdhVlINC6xL6iz17KioGNS4wQRwwWZBIQsfMAey+uZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E2wmS+l1;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B07606A6A3
	for <linux-samsung-soc@vger.kernel.org>; Sat, 19 Dec 2026 06:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B07606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E2wmS+l1
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2baaf7599so3135382b3a.2
        for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 22:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797661290; x=1798266090; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ANQnqLYJ6lwx/Vvls3e8zREVISpmmRaynlBj8G2fGcQ=;
        b=E2wmS+l1EtEVCR20bLvx7PqIJC+2yW8D5ZTli6hHw+aWkuqMftzRnZdI+576czeW71
         74GMfOZ29+eg76YcJZYCSjam58exBObXKeIyI+reGhIIVLDHFF1f6Kc40z6rZ+vG7voI
         t/t/2FHDQ3mo7Xb+zzUhTnusxYjHwsWRuMBAoKYfsGOwFDImmPBYS0JGxqJDty6RtTgm
         klY9KDc5fsdO020bnvRBkpGmDvkjio+xVNcfROs/LSu5P+sEnVX6LB1NWECSxcuyn348
         pfR49zP8HdqGpM5u+3JxXqJ+uTasq66vqefowjdTfU1235CPTSJzFhijZWp+3uelja1k
         4nbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661290; x=1798266090;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ANQnqLYJ6lwx/Vvls3e8zREVISpmmRaynlBj8G2fGcQ=;
        b=Xr7hBKEbX/tbwNNfdy/XL2DgjYmNghgsz89zOeRypwzIjf5V0urttl9ka7WiY1m7c/
         gbVZKyD2Wc/rnxtJk7e2ajZ27IvUkg9txoYN4KxjMpal6xuG2OS9dOeLdthLcbzFbjOb
         Ln8qy1zLuYNcCiscZMBBfkcQNyxopGSIkBI2r/L7BiWDa40Dss0fVgMy1fTii3Ng5a4g
         Vy/DbOcjfuDxFbQKBobM685m9LYm9orfltXzAZ+Ic4ohCeYvnXam/SFz5eJEvLjZp5cT
         94HKq8GAeixTIYAk5tE+eO16oprjJJOO8AHKxHTXRVmzPlw73DvOMDupG3icwjP2TxiB
         V/XQ==
X-Forwarded-Encrypted: i=1; AL+hErEmoZQb2X7ttaKqn/4OdFj1k3grpXZmDWq4PekL9KJKacognFnKLyY9Agiw2+08rqPjNZ3SDltfvsI+uhQWVoZBBQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHRSQ4AutCrkX/jdmeEYpHSVij5/ev3FUFl2bWRJ+9JZT/ElkPu
	Ub7I8TKDoSuiK9WF4Mr1+ptePmq+ZDB5+1UINXzODaI4gqp7ZQg2hUGukf49ue01PBQ76Wuubxy
	mH6XvXu4/oTMzPmy/0w==
X-Received: from pfbi17-n2.prod.google.com ([2002:a05:6a00:a511:20b0:89f:d3bc:a1ad])
 (user=rdbabiera job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:28c5:b0:8e2:de49:804d with SMTP id d2e1a72fcca58-8f2460a2d55mr606344b3a.31.1797661289568;
 Fri, 18 Dec 2026 22:21:29 -0800 (PST)
Date: Sat, 19 Dec 2026 06:21:20 +0000
In-Reply-To: <20261219062115.3928958-9-rdbabiera@google.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261219062115.3928958-9-rdbabiera@google.com>
X-Developer-Key: i=rdbabiera@google.com; a=openpgp; fpr=0B74D21BCA57BD40083A73A0DB00FC8CD80B20A1
X-Developer-Signature: v=1; a=openpgp-sha256; l=2610; i=rdbabiera@google.com;
 h=from:subject; bh=/ciwnCP/qKzPz9hSQzP2h8lW2WzVDZPg12N9cbyEbRQ=;
 b=owGbwMvMwCV2m+FPzw1uhYWMp9WSGLLVlGIDmzNq5B/bbW7gv8fmlSrm+d3FT5H1S0+yq1Pbx
 IvWF9U6SlkYxLgYZMUUWbhLLkmfCt/rwGFVvABmDisTyBAGLk4BmMjVawz/A3fPCzc+9oi5j7n/
 oLXRbg9ttwf7qiJfrvOcVnbPzGVlMCPDT/5ZR/bd/W1++I/SAsW99tt43YXEC1PrlDO0zcIjP7p wAwA=
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219062115.3928958-13-rdbabiera@google.com>
Subject: [PATCH 4/7] usb: dwc3: Split out and export dwc3_enable_usb3_susphy()
From: RD Babiera <rdbabiera@google.com>
To: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, 
	mathias.nyman@intel.com, vkoul@kernel.org, peter.griffin@linaro.org
Cc: andre.draszik@linaro.org, tudor.ambarus@linaro.org, 
	neil.armstrong@linaro.org, mani@kernel.org, badhri@google.com, 
	linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, RD Babiera <rdbabiera@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

A glue driver may need to control the usb3 phy suspend without
touching the usb2 phy, for example to keep the usb3 phy out of suspend
across a soft reset. Split the usb3 part out of dwc3_enable_susphy()
and export it.

Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Signed-off-by: RD Babiera <rdbabiera@google.com>
---
 drivers/usb/dwc3/core.c | 22 +++++++++++++++++++++-
 drivers/usb/dwc3/glue.h | 10 ++++++++++
 2 files changed, 31 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index 504f266f1af4..f9bd11cb851e 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -125,7 +125,7 @@ static int dwc3_get_dr_mode(struct dwc3 *dwc)
 	return 0;
 }
 
-static void __dwc3_enable_susphy(struct dwc3 *dwc, bool enable)
+static void __dwc3_enable_usb3_susphy(struct dwc3 *dwc, bool enable)
 {
 	u32 reg;
 	int i;
@@ -141,6 +141,20 @@ static void __dwc3_enable_susphy(struct dwc3 *dwc, bool enable)
 
 		dwc3_writel(dwc, DWC3_GUSB3PIPECTL(i), reg);
 	}
+}
+
+void dwc3_enable_usb3_susphy(struct dwc3 *dwc, bool enable)
+{
+	guard(spinlock_irqsave)(&dwc->lock);
+
+	__dwc3_enable_usb3_susphy(dwc, enable);
+}
+EXPORT_SYMBOL_GPL(dwc3_enable_usb3_susphy);
+
+static void dwc3_enable_usb2_susphy(struct dwc3 *dwc, bool enable)
+{
+	u32 reg;
+	int i;
 
 	for (i = 0; i < dwc->num_usb2_ports; i++) {
 		reg = dwc3_readl(dwc, DWC3_GUSB2PHYCFG(i));
@@ -153,6 +167,12 @@ static void __dwc3_enable_susphy(struct dwc3 *dwc, bool enable)
 	}
 }
 
+static void __dwc3_enable_susphy(struct dwc3 *dwc, bool enable)
+{
+	__dwc3_enable_usb3_susphy(dwc, enable);
+	dwc3_enable_usb2_susphy(dwc, enable);
+}
+
 void dwc3_enable_susphy(struct dwc3 *dwc, bool enable)
 {
 	guard(spinlock_irqsave)(&dwc->lock);
diff --git a/drivers/usb/dwc3/glue.h b/drivers/usb/dwc3/glue.h
index a3c8d339f050..73c60525e74c 100644
--- a/drivers/usb/dwc3/glue.h
+++ b/drivers/usb/dwc3/glue.h
@@ -163,6 +163,16 @@ void dwc3_gadget_exit(struct dwc3 *dwc);
  */
 void dwc3_enable_susphy(struct dwc3 *dwc, bool enable);
 
+/**
+ * dwc3_enable_usb3_susphy - Control SUSPHY for all USB3 ports
+ * @dwc: Pointer to DWC3 controller context
+ * @enable: True to enable SUSPHY, false to disable
+ *
+ * Enables or disables the USB3 PHY SUSPEND for all available ports.
+ * It takes dwc->lock internally.
+ */
+void dwc3_enable_usb3_susphy(struct dwc3 *dwc, bool enable);
+
 /**
  * dwc3_set_prtcap - Set the USB controller PRTCAP mode
  * @dwc: Pointer to DWC3 controller context
-- 
2.98.0.rc1.299.g237ac43ce3-goog

