Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661294;
	b=DZUQB3DlURbUPI2RJiz4eP+6aEPaLNvyTj7RjlB9easI1NzpJArjocyvD27KGgdUcvdV
	 c/+gLFF92Q8HC6kZE7vtZ1tx+Nbr/dknm+lGFURJ9qh+BRf4pX/76K9n7nffg1qyjCmFq
	 ANNkArBKsXijAvvfHHxs6xj4+IabPVleXUie6qGC/1hXKqA7POS7FSdQR7Mu2VU2UmGGl
	 PZ5662+BjbLJgXzq0MFatfM4vN3Pl4uTQAdYdUxgRHZPvBt8WR+V4wyaM2BlF8uBTGMJg
	 T/q3RwGklrD41VL4/3IyfyJFNRu3KOWfKIx/1XVBR15whZsKXMRysLJFZRZeDxB+7yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=yjzYigh1Ffbq3iHqts0jkLCZ96l59Fmmo3jk1KMKkpg=;
	b=yOoO/1rRmMQM6r4ZmlmPWPW3zKzgQOH3mpSCIlNmIoNNCeq2V1EYvLj6NvSzHZyTRG0W
	 L8ybyWWrZ41LYjwtsZJoipjEaXFQ+XE/0VlQqyyxndPcgW/F6LLc14JWypFCabhCwtgP/
	 huP4GpusrKrD9pmg6Rz0RsmPNijkr8JXaHcXFaMul3KHJxq1JcpJc89ZzS4oeku4qoXEp
	 cc7s2rrikACSyIZ3zCG14rYv3CLeuC1lH8dh02slGMzJIDvfFoS/kz+z9BV6QM6kd04Wj
	 fLq6OF29xYOYYcJO2d6yMVBe81PjF54pDgKKZLdyN3VxBcBSFJnZPM6cf96hqvJq+yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T+hcsRbO;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ACE960A262A
	for <linux-samsung-soc@vger.kernel.org>; Sat, 19 Dec 2026 06:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ACE960A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T+hcsRbO
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f02c63901aso25375935ad.3
        for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 22:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797661294; x=1798266094; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yjzYigh1Ffbq3iHqts0jkLCZ96l59Fmmo3jk1KMKkpg=;
        b=T+hcsRbOHPLyEG+G1BKAamnwt/m5rK6I5dzfBxMtqxieBpDm/OT/+OwKItIOZnpOmX
         52A26U91MX0ZJAXDA7zgyE8IjGRiXWSkFijGh0govBJiUDEMIQ2NlX8dCG5eZyeD8G2/
         Fy9H6MIqnNISoNy6fcP5SUpG5a8qXqCIH4X4TvMr/4cwkKK6iHUMziXS0M0ni3XhfC9i
         8VTT+cceRXVFV3vbSAhy1PCIpTt6D4b320leGUpnc2xeM2upwT1/K6/YJhU7v5Pd0sor
         NNRhdwfaHOUN8lPSbaUyOD0/+/pV9M422ALxbs3UxNPr4+yBW9Vhg5rNFqeGPFnPKpyG
         FaGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661294; x=1798266094;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yjzYigh1Ffbq3iHqts0jkLCZ96l59Fmmo3jk1KMKkpg=;
        b=iYhaEKQJKUD+4VhFZVT3UEdqVsULKpeCH604J8037l5btV8dN1p8NkPPW+vWViJGOY
         s4h8g5w/iptyr6ZldGQUBS6wyB/O9jW9cCHX0FlqW+kz1CKheY5bt+8uteZN0Gqb+VB9
         iZoZdudoImiSLmNWILzD4FgjxdLnFYjfe0gqu/qieV4xR2Vw8hNxhK82p4Kf1xLvrTcz
         UID+fs/fAqu2P2oOshiFjgKfDIbE4JINJXsbTS4xZa81sT7ZMcPOe2IrTxFk1xuGIPjG
         zz0sG4af4AaZJ/MrzVYp70rY1/zQabzQGdkWeiF3/Gj2DnWlmgjN1DSBaNZ4/1KOMtd9
         GzhQ==
X-Forwarded-Encrypted: i=1; AL+hErHlxWlg773cLCnakFdUM75EkPFAgh8sZ9SbaCuNP3Bkcz0RSRaSTVE3JJoXNIYlLcUxqMquggUZXL3YsYnbcLKKFA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFFTUcFZpe84Ysvw7IJLbeut2u+qPUImC74huuCZsndDagMHsR5
	wpJqgZ5hpTnTZff3p3fZj+wJkLxhCLvlOA6fh7VFpLXrtH+9g6sz6sThqcPyTUNu2Zd+JaFxh/3
	CsukKK0UCZEgihXnnRQ==
X-Received: from plhd15.prod.google.com ([2002:a17:903:230f:b0:2f1:2f1e:a8b4])
 (user=rdbabiera job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:3888:b0:2f0:a8b5:4330 with SMTP id d9443c01a7336-2f58cca1d3amr7201685ad.18.1797661293510;
 Fri, 18 Dec 2026 22:21:33 -0800 (PST)
Date: Sat, 19 Dec 2026 06:21:23 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5121; i=rdbabiera@google.com;
 h=from:subject; bh=VO9Cbu/8YywPkbfCe+98YVmiqUYPgk4yxNPPFP3nfzY=;
 b=owGbwMvMwCV2m+FPzw1uhYWMp9WSGLLVlOJMNrE035nszTYlb9p7N9/vho4uDk46nz+oZWuX+
 eUUekV3lLIwiHExyIopsnCXXJI+Fb7XgcOqeAHMHFYmkCEMXJwCMJFT3YwMvUkGH85rHumPedo8
 O/3JRbtzTlr5BX5FZiuEd7u5/pXrZvif9ujCarvPOttuWjYxaL3cM2nnvhMn9+t3TxPLNHK5yRz IAAA=
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219062115.3928958-16-rdbabiera@google.com>
Subject: [PATCH 7/7] usb: dwc3: google: Add STAR 6887553 soft reset workaround
From: RD Babiera <rdbabiera@google.com>
To: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, 
	mathias.nyman@intel.com, vkoul@kernel.org, peter.griffin@linaro.org
Cc: andre.draszik@linaro.org, tudor.ambarus@linaro.org, 
	neil.armstrong@linaro.org, mani@kernel.org, badhri@google.com, 
	linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, RD Babiera <rdbabiera@google.com>
Content-Type: text/plain; charset="UTF-8"

On DWC_usb31 2.10a and earlier, a controller soft reset can break the
controller's handshake with the ComboPHY Type-C Assist (TCA) block,
causing TCA mode switches to fail (Synopsys STAR 6887553).

Work around it in the soft reset glue ops: force the ComboPHY MPLLA off
to stop pipe_pclk until the reset is asserted, and mask the TCA request
with the ss_rxdet_disable override until the reset completes. Keep the
usb3 phy out of suspend during the sequence, as its registers cannot be
accessed in P3/P4.

Co-developed-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Signed-off-by: RD Babiera <rdbabiera@google.com>
---
 drivers/usb/dwc3/Kconfig       |  1 +
 drivers/usb/dwc3/core.h        |  1 +
 drivers/usb/dwc3/dwc3-google.c | 64 ++++++++++++++++++++++++++++++++++
 3 files changed, 66 insertions(+)

diff --git a/drivers/usb/dwc3/Kconfig b/drivers/usb/dwc3/Kconfig
index c86c1ac293bf..093fed1e16fd 100644
--- a/drivers/usb/dwc3/Kconfig
+++ b/drivers/usb/dwc3/Kconfig
@@ -237,6 +237,7 @@ config USB_DWC3_APPLE
 
 config USB_DWC3_GOOGLE
 	tristate "Google Platform"
+	depends on PHY_GOOGLE_USB || !PHY_GOOGLE_USB
 	help
 	  Support the DesignWare Core USB3 IP found on Google Tensor SoCs,
 	  starting with the G5 generation (Laguna). This driver includes
diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index 3632323cbf08..33dd52734c8f 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -1345,6 +1345,7 @@ struct dwc3 {
 #define DWC31_REVISION_180A	0x3138302a
 #define DWC31_REVISION_190A	0x3139302a
 #define DWC31_REVISION_200A	0x3230302a
+#define DWC31_REVISION_210A	0x3231302a
 
 #define DWC32_REVISION_ANY	0x0
 #define DWC32_REVISION_100A	0x3130302a
diff --git a/drivers/usb/dwc3/dwc3-google.c b/drivers/usb/dwc3/dwc3-google.c
index 213c03048aa0..c4dcb88746c2 100644
--- a/drivers/usb/dwc3/dwc3-google.c
+++ b/drivers/usb/dwc3/dwc3-google.c
@@ -8,18 +8,21 @@
 
 #include <linux/bitfield.h>
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/iopoll.h>
 #include <linux/irq.h>
 #include <linux/kernel.h>
 #include <linux/mfd/syscon.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/phy/phy-google-usb.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
 #include <linux/regmap.h>
 #include <linux/reset.h>
 #include "core.h"
 #include "glue.h"
+#include "io.h"
 
 /* HOST CFG registers */
 #define HC_STATUS_OFFSET 0x0
@@ -69,6 +72,7 @@ struct dwc3_google {
 	int			hs_pme_irq;
 	int			ss_pme_irq;
 	bool			is_usb2only;
+	bool			usb3_susphy;
 	bool			is_hibernation;
 };
 
@@ -358,6 +362,64 @@ static void dwc3_google_program_usb2only(struct dwc3_google *google)
 		     google->usbint_cfg_offset + USBCS_TOP_CTRL_CFG1_OFFSET, reg);
 }
 
+static bool dwc3_google_needs_reset_wa(struct dwc3 *dwc)
+{
+	struct dwc3_google *google = to_dwc3_google(dwc);
+
+	return !google->is_usb2only && DWC3_VER_IS_WITHIN(DWC31, ANY, 210A);
+}
+
+static void dwc3_google_soft_reset_prepare(struct dwc3 *dwc)
+{
+	struct dwc3_google *google = to_dwc3_google(dwc);
+	struct phy *usb3_phy = dwc->usb3_generic_phy[0];
+	int ret;
+
+	if (!dwc3_google_needs_reset_wa(dwc))
+		return;
+
+	google->usb3_susphy = dwc3_readl(dwc, DWC3_GUSB3PIPECTL(0)) &
+			      DWC3_GUSB3PIPECTL_SUSPHY;
+	dwc3_enable_usb3_susphy(dwc, false);
+	google_usb3_phy_set_ss_rxdet_disable_override(usb3_phy, true);
+
+	/* Give the usb3 phy time to exit P3/P4 before accessing its registers */
+	mdelay(2);
+
+	ret = google_usb3_phy_mplla_force_off(usb3_phy);
+	if (ret)
+		dev_err(google->dev, "failed to force the MPLLA off: %d\n", ret);
+}
+
+static void dwc3_google_soft_reset_asserted(struct dwc3 *dwc)
+{
+	if (!dwc3_google_needs_reset_wa(dwc))
+		return;
+
+	/* Wait 2ms to ensure the controller completes an internal handshake */
+	mdelay(2);
+
+	google_usb3_phy_mplla_override_release(dwc->usb3_generic_phy[0]);
+}
+
+static void dwc3_google_soft_reset_done(struct dwc3 *dwc)
+{
+	struct dwc3_google *google = to_dwc3_google(dwc);
+
+	if (!dwc3_google_needs_reset_wa(dwc))
+		return;
+
+	google_usb3_phy_set_ss_rxdet_disable_override(dwc->usb3_generic_phy[0],
+						      false);
+	dwc3_enable_usb3_susphy(dwc, google->usb3_susphy);
+}
+
+static const struct dwc3_glue_ops dwc3_google_glue_ops = {
+	.soft_reset_prepare = dwc3_google_soft_reset_prepare,
+	.soft_reset_asserted = dwc3_google_soft_reset_asserted,
+	.soft_reset_done = dwc3_google_soft_reset_done,
+};
+
 static int dwc3_google_probe(struct platform_device *pdev)
 {
 	struct dwc3_probe_data	probe_data = {};
@@ -440,6 +502,8 @@ static int dwc3_google_probe(struct platform_device *pdev)
 	probe_data.dwc = &google->dwc;
 	probe_data.res = res;
 	probe_data.ignore_clocks_and_resets = true;
+	google->dwc.glue_ops = &dwc3_google_glue_ops;
+
 	ret = dwc3_core_probe(&probe_data);
 	if (ret)  {
 		ret = dev_err_probe(dev, ret, "failed to register DWC3 Core\n");
-- 
2.98.0.rc1.299.g237ac43ce3-goog

