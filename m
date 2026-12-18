Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589293;
	b=WCuhYH9Ky5L1iGxFhqEvPRHPqJpURwXpiMGKCCix5tqS7IyxP3aIWfTlQtvidU1tJBBz
	 ClxwE6y/qzwGqtLjL+WklTnRQR9MLqgovPA2Eam54+v9BIcJt/AEnYo4qXl9o35jPZH/X
	 6cepwIgh9lV58eG9MTNs2IvpU79LwRvaOmD7ofd7xPDVRqDb+UXxNYG5ySL/2+KeVDDZt
	 sT6t//iWRLzO74Ldw8ioL1hm9ZHDaI4WntZul/ovE5rW8XgX0okXBUS9O2uponeqgnrN1
	 qGz5/hq/QCiKaH0Q6PnLAKBddXXhcsg3bRsx1XZy6MdgdIgqDiDjEmEqsmCiGTMhDNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=2YIrjghQLA/rbVExE03EqLL/pR45XPgromt/ZM/vDVc=;
	b=GMZGGd9dGJWkSjZk2tCV+5JdJ7O1IBelvZvqnMKHouacaTNYXHZ34vgdGoUtmUFTVkAu
	 A+OFJHCYLjHpAiOFX5n1zHcb2aRBKxRMV5Ee0GIG9ImpP/4X1AvhJl6QFTeC3euVvYxU0
	 VOEGhVUh+8nO1dvlqTHkzYO5+23laI8FHOjMSlesgHVJlHTGyCKGRFOp9R3udGcjyomK0
	 Z8/+0+zy3gCS/qMiOGnT9V0gP5n9TGUx/sn96KL1Ou5BSF6pKifVXMFqKLfGsSgyNvo1d
	 F6BCEERP1YUv7WKDbGvyWXi4VL0zffo1YrORE5T9lrV7x5ADF+KAnoO+ZzYkPnhxuSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t2HccLXz;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 706C7606A336
	for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 10:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 706C7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t2HccLXz
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55ae474103so241161166b.3
        for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 02:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589291; x=1798194091; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2YIrjghQLA/rbVExE03EqLL/pR45XPgromt/ZM/vDVc=;
        b=t2HccLXzIi2jThMZMFSMeXRTzokY7GxbLXzCKGWpGxQbl+QmpmBpmU6c67f0kETbGS
         MvfpDHGG/PUbo73AxkboJX3UR6Ga+p9l989RPe6YEEF0O4QM2tXH5mVY6t3fxmfi6h7P
         t5JbcMDLtS/u9j0YrlIW1yj0iAVXSpb2ehoZ3OS0sdS/YurwmiTYmHxV08BkLiv4TMZS
         ocYNtel5hQDww06M/PDyBCaFA8ayFMT4hErLyHxvQDBJJ5QLt3P03Lfq4geEGV/PFPM3
         /c/u69ArC4He4gmyQ4MRCxv9G/aUJdfNKu8EFt36S5jtSouaw3MzFQ0VF/TZjPBBVX2e
         GBJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589291; x=1798194091;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2YIrjghQLA/rbVExE03EqLL/pR45XPgromt/ZM/vDVc=;
        b=RSFt+wLrDYGH3ON+/6iTDROEhZZQK7dc89auU7yIYaLFRnDKqMf1Maf9z2fx+GicDT
         toZJ04QDdKvRwX2C5lHGH24CNquKEtPnR25X55kbMAcgfB4hozZqqinlT8L/6TS7fK9B
         +wAfwbWO5CRQ/VUQLDk52/ABnj0ck4RAyW+FIalUAMS1KF4sbnio78zLl1muUzvJ2fEa
         PsboGIZnJSuWiuNGu2DDtUBQnWVObunrRXN/g2EYSCrTLOBSFaP3GHRgRHE7i8Eq7wGj
         IMYsioVV4v+8w178HS0RLPZzaPFFEZmTFu0ZExbKP2Y7fE0JB/ZDTP2jW+8b45akb50D
         7Wcw==
X-Forwarded-Encrypted: i=1; AL+hErH0TZ1aruBXMm5L524UmaDG4BDgMIPezMnBn43S3quCntl8CxV8tAtF9AFy8+PCOf6gEk7HYRaJGY/JIZWbLP9EqA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFE5Baea79g6d5urlk85klSqPZxFr9W8AzRKEQSnSNCcEArkb9s
	A0JiIII6qdggT9/wCilOe3Y+Bdr3QhFwIFKFuZktQHMHUaB4LXSxV6py+Y2Fo62vDtw=
X-Gm-Gg: AZFdTZfKcF5yb6vK3h0vHX5A5q9NIhg4xbfl8M/SqzsLiDdz8nBstZCrsYhqKb219IC
	6ApCtvyMZ6t6S0wxjSaRNMljPSOPJsKUsZb3Po8ltKLocFUdI//q8KYiGRSw58OYDiZeDQSvf33
	tpUuez55pG6Ux62y6opMtkNgIw6bL5ytT6cPc296u+LU7zk99EcXlsGdw/PCE2yd+RCLbjlY9X0
	IJFBORiuXXurkoilh0rKTs/5Pj5XCbZGhNjPVr6DxoqAx5/gfiYdMLPrl9+ztZeeKdykNHvZebG
	zzo5YdulSrSfNMiev4cZFMD2Fl1/lBLhGencTpkUUphWai+l0mfzNns8KJqQosAlWXR1fCFNiVe
	vj9T/PjVnFx8Uvn8mRI3GTLrhgBDIHRIR7oQ3s6j1CKsHqDH/yHp61/E0PkutzGyA4SC0OG3LGt
	qNOO7dl9MN3evj8RUuXM5OH6aoQ4VPF+j5Ze5rjTBjCsDtM3BlhLk6HNTdS2r+dqPHDWdvFT4MK
	R5jHMgIxmJk/g8tFT+Fc6nFgOwAoDudb00B/f7d1zLXrR9RJEF3r442McM4zMfKnFjF0tGnuHN8
	AWB9T6k59KinQdbeuqwOn4R0Ubdp8s5gF7cmbgq1QxeMMqnatcpOrlN+t0ahPhrQyY9ywh77eAh
	w+B2uKPAP38Z83x19Cn5CowHqss0oV0vQBAAa4gDH
X-Received: by 2002:a17:907:3c8f:b0:c56:77b4:8893 with SMTP id a640c23a62f3a-c56a35c455bmr343525366b.23.1797589290841;
        Fri, 18 Dec 2026 02:21:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb4d93sm252592066b.48.2026.12.18.02.21.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:21:30 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 18 Dec 2026 10:21:29 +0000
Subject: [PATCH v3] phy: phy-google-usb: reset USB3 PHY before init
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
Message-Id: <20261218-lga-usbphy-init-v3-1-62e0ba556116@linaro.org>
X-B4-Tracking: v=1; b=H4sIACgJJWsC/3XNwQqDMAyA4VeRntdhoit2p73H2KFqqgGp0royE
 d991csYbOT0B/JlFYE8UxDXbBWeIgceXYrilImmN64jyW1qgTkqANBy6Ix8hnrqF8mOZ2kUllW
 hyFpUIl1Nniy/DvH+SN1zmEe/HA8i7Nv/VgSZpqWSclI1aLgN7Iwfz6PvxI5F/ACY/wAwAagvt
 qp1Y6CgL2DbtjfVkHx18AAAAA==
X-Change-ID: 20261119-lga-usbphy-init-a624836eff26
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, RD Babiera <rdbabiera@google.com>, 
 Neill Kapron <nkapron@google.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-phy@lists.infradead.org, stable@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

google_usb3_phy_init() assumes that the PHY is in reset and that the
Type-C Assist (TCA) block is in its power-on state. Neither is the
case when the driver probes for the first time on Pixel 10, where the
boot loader has used USB before: the PHY is out of reset and
operational (lane0 phystatus is low right away, whereas it takes about
12ms for a PHY that really was in reset), and the TCA has been
switched to USB already (TCA_TCPC reads 0x1).

When the PHY is initialised in that state, the soft reset of the DWC3
controller hangs in about one out of four boots on blazer (Pixel 10
Pro, 12 of 50 boots), with DCTL.CSFTRST still set seconds later:

    dwc3-google c400000.usb: DWC3 controller soft reset failed.
    dwc3-google c400000.usb: error -ETIMEDOUT: failed to initialize core

In addition, google_usb3_phy_power_on() waits for the TCA to report
that the transition to 'no connection' has completed. The TCA starts
that transition by itself after a power-on reset (TCA_TCPC resets to a
request for it). Without a power-on reset there is no such transition,
and the wait only succeeds as long as the event is still pending from
earlier. Just asserting the PHY resets before initialising the PHY is
therefore not enough: the event was gone in 8 of 32 boots then, and
powering on the PHY failed with "PoR->NC transition timeout".

So, before initialising the PHY:
* assert its resets and drop the reference clock request, which is the
  state google_usb3_phy_exit() leaves the PHY in
* clear the TCA's events and request the transition to 'no
  connection', so that google_usb3_phy_power_on() waits for a
  transition that this initialisation has caused

The resets are kept asserted for 1ms. That is the duration that has
been tested, not a documented requirement.

With this, USB came up in 20 of 20 boots on blazer, and in 25 of 25
re-probes of the controller (unbind and bind of dwc3-google).

Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB PHY driver")
Cc: stable@vger.kernel.org
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Reviewed-by: RD Babiera <rdbabiera@google.com>
Tested-by: RD Babiera <rdbabiera@google.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v3:
- add Cc: stable@vger.kernel.org because it will likely miss v7.4
- no code changes
- Link to v2: https://lore.kernel.org/r/20261209-lga-usbphy-init-v2-1-295f8b9ca13e@linaro.org

Changes in v2:
- rebase onto next-20261208
- collect tags
- Link to v1: https://lore.kernel.org/r/20261119-lga-usbphy-init-v1-1-1de4e0e6b191@linaro.org
---
 drivers/phy/phy-google-usb.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index 2acdb2b0e534..4d70b2f1cfe3 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -8,6 +8,7 @@
 #include <linux/bitfield.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
 #include <linux/kernel.h>
@@ -366,6 +367,25 @@ static int google_usb3_phy_init(struct phy *_phy)
 		return 0;
 	}
 
+	/*
+	 * The PHY might be running already, e.g. because the boot loader has
+	 * used USB. Start from the state google_usb3_phy_exit() leaves it in.
+	 */
+	ret = reset_control_bulk_assert(inst->num_rsts, inst->rsts);
+	if (ret)
+		return ret;
+	set_pmgt_ref_clk_req_n(gphy, false);
+	usleep_range(1000, 2000);
+
+	/*
+	 * Request the transition to 'no connection' the TCA does by itself
+	 * after a power-on reset, and clear the events of what happened
+	 * before: google_usb3_phy_power_on() waits for it to complete.
+	 */
+	reg = readl(gphy->usb3_tca_base + TCA_INTR_STS_OFFSET);
+	writel(reg, gphy->usb3_tca_base + TCA_INTR_STS_OFFSET);
+	writel(TCA_TCPC_VALID, gphy->usb3_tca_base + TCA_TCPC_OFFSET);
+
 	reg = readl(gphy->usb3_tca_base + TCA_CTRLSYNCMODE_CFG1_OFFSET);
 	reg &= ~TCA_CTRLSYNCMODE_CFG1_XA_TIMEOUT_VAL;
 	reg |= FIELD_PREP(TCA_CTRLSYNCMODE_CFG1_XA_TIMEOUT_VAL,

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261119-lga-usbphy-init-a624836eff26

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

