Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661287;
	b=W3C1CcMfOKy+DT701pSLnqKtWO+gmHAjY0EmXhhh5kbT5nWlMmLkcUENLVkp+2P/Fvcq
	 srps00C1TUllntvLHg69xBcacSoy04GpgzGDqE1rQQTwn5SVMfIRgsu7mcfKrPlnaW3vj
	 OHfb6/7eDnKREDefL97gPBSrHpejnlIxLrHXvDm954JVDFnFo6VsWh4OOkwa+a6h7h08x
	 wQYaW5GHFgd3/fMOZydzGMILggJT2pil3AmCuaE7AU3irt9rnASx15+0+td7WcA0Dc93U
	 bzcBI35hyPHjl/9hvkL9tsGtM62rxRC8k8fRPFp8/kWHhdUOxeepIxnDtNJgWsJLNzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=9ozxeR2iwYvqWTdCro0aEzHgzQ+0twB8B96uBvD57Ig=;
	b=ubX6pPNPizRbh6ycFAmPmppOSRMCIxl1pMpIbllu7XHgoCrECwMYje30hZwAvCf0h6i0
	 vGlIaqFMexzRYE5FXdiGErVq3fmAaM1ivsgubiUtIDbeDfiTsSa3vF+97855dI0vdsvSU
	 UdVdW7VNPENqxtbCVgL6MMhtlZzWW3JvOU0oFRbHG3HZdGPO5ESuxu0ISQ6jQZ2A3+br9
	 U3PtALMdawRNocxUyZrJhcuCIzZs5S/v0jQCUpppWifNbqIDtVZGjYV/jR5T5dqPZqwAx
	 qojWt1csoBDPtDPzmge8SfBzJglMBbQ3881ycZei7cHnKyryQB90zk5uKfgRimzQvFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f+L6QKs3;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE6B606A336
	for <linux-samsung-soc@vger.kernel.org>; Sat, 19 Dec 2026 06:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FE6B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f+L6QKs3
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so1889672a12.1
        for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 22:21:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797661286; x=1798266086; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ozxeR2iwYvqWTdCro0aEzHgzQ+0twB8B96uBvD57Ig=;
        b=f+L6QKs3RatLFOm8S1KkCDJxO9UvTE4b2WAezOUDq24Vml9WoOB90C1to+GC8PuuQG
         U/lRbFYYAMVW9XoCubTvczNAheUr8WPaB0CYHGaM2fysC0wTlEhOKUSuc8juh+QxRH+2
         7IxGL3AEN8bKkrVrBUmMnpBeQZcTqXb3iJHYFuuXa1bd6+NJzeQ3oOfu8H5k/wbj11nJ
         /+2YcsJBRB0J6KSQCI0nVwPJj1exXi9rijL1Z91caolNGPlBe2zBLKDxc/VAf+Q/0XVb
         t0562fd7LOhMdNcDEa9NYzhPqHG8sXMRgj5t/WklJsTD0v1NFw7YMTreBLwLdY/IIcKY
         Rz8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661286; x=1798266086;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ozxeR2iwYvqWTdCro0aEzHgzQ+0twB8B96uBvD57Ig=;
        b=S2ghmzqpLhAnobqHhpP0ea5zKILZAzBLUdupWs1N5AyNUaTMVtuSnoB5Rc/NpPcsrK
         kY2Sx17vtZbPCbUUismBvEFZtev0/NBTeIHirKPJT2DnD/SL6NjwVyq/OMZuauJSjC6Y
         xfp27bWNa7P3Las6d5MkTISiQYCgYWAGStxbes1QgAoY2qFBCZrvKnSLjjeONwxeNl5/
         VqBdcGiVgQ4o3s+s8asapgK7q+d4iHWJhtH2zetJcW68LghvhwqWwPTpk2GyBEuVKZ5H
         ZIUUREm/nTzwbFGSjwtcGpGCHNC0yBjVqj1RpxIHxSfrjylUeXW8d/KemtIMPsHdUOQl
         TTOw==
X-Forwarded-Encrypted: i=1; AL+hErE2H3nnOycEwRmw+a0RlPnVOG7kRA1iS7mO5rnHY7wacbUdQtb2euRyXnzXfQfkfEBpZzfng4V+XXZvC0SLXX6H3A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHp6KurzBA4p+Mb+jbBo2en19loeY+xAPYAw67VGkXeLFnJuGCk
	J71EGv5xq7RLYUkM02EV291SHkyP8+AZGlLHg0dVFxYvO4lUgn3Xt53IR+VBxhoh+VwdSrbObQu
	lom++1snb5iFjy4aV7w==
X-Received: from pgcga19.prod.google.com ([2002:a05:6a02:6693:b0:ce1:cd5c:2b87])
 (user=rdbabiera job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:7f91:b0:3eb:a7ca:4d71 with SMTP id adf61e73a8af0-42cd04d544fmr683806637.43.1797661285852;
 Fri, 18 Dec 2026 22:21:25 -0800 (PST)
Date: Sat, 19 Dec 2026 06:21:17 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5915; i=rdbabiera@google.com;
 h=from:subject; bh=XpTBYnpi6YdFbuqldTdYFtBwh8UIOQTt76Qwy+PrAoA=;
 b=owGbwMvMwCV2m+FPzw1uhYWMp9WSGLLVlKIL9/YGv5ityJ/n0KVg/fKNy8llxnVOzTq9xcc2t
 v6Jj1rZUcrCIMbFICumyMJdckn6VPheBw6r4gUwc1iZQIYwcHEKwESMfRkZ5j1LmJi85PrRzXWm
 xn8axUO4w39GPwpx/Rjdxv7V5/NuN4b/CXHafQW3wgsYt/4Xlr1geZvX4GbAid2si3/5F+stO/i NDwA=
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219062115.3928958-10-rdbabiera@google.com>
Subject: [PATCH 1/7] usb: xhci: Add platform hooks around the host controller reset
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

Some platforms must act on their phy around USBCMD.HCRST. For example,
a workaround for DWC_usb31 2.10a and earlier stops the phy pipe_pclk
before the reset and restarts it right after.

Add optional reset_prepare, reset_asserted and reset_done hooks to
xhci_reset(), and let xhci-plat users provide them through
xhci_plat_priv. reset_done is called even if the reset times out. The
hooks may run under xhci->lock, so they must not sleep.

Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Signed-off-by: RD Babiera <rdbabiera@google.com>
---
 drivers/usb/host/xhci-plat.c | 32 ++++++++++++++++++++++++++++++++
 drivers/usb/host/xhci-plat.h |  3 +++
 drivers/usb/host/xhci.c      |  5 +++++
 drivers/usb/host/xhci.h      | 34 ++++++++++++++++++++++++++++++++++
 4 files changed, 74 insertions(+)

diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
index 36227f038d4d..c64ea227a1bf 100644
--- a/drivers/usb/host/xhci-plat.c
+++ b/drivers/usb/host/xhci-plat.c
@@ -63,6 +63,36 @@ static void xhci_priv_plat_start(struct usb_hcd *hcd)
 		priv->plat_start(hcd);
 }
 
+static void xhci_priv_reset_prepare(struct usb_hcd *hcd)
+{
+	struct xhci_plat_priv *priv = hcd_to_xhci_priv(hcd);
+
+	if (priv->reset_prepare)
+		priv->reset_prepare(hcd);
+}
+
+static void xhci_priv_reset_asserted(struct usb_hcd *hcd)
+{
+	struct xhci_plat_priv *priv = hcd_to_xhci_priv(hcd);
+
+	if (priv->reset_asserted)
+		priv->reset_asserted(hcd);
+}
+
+static void xhci_priv_reset_done(struct usb_hcd *hcd)
+{
+	struct xhci_plat_priv *priv = hcd_to_xhci_priv(hcd);
+
+	if (priv->reset_done)
+		priv->reset_done(hcd);
+}
+
+static const struct xhci_reset_ops xhci_plat_reset_ops = {
+	.reset_prepare	= xhci_priv_reset_prepare,
+	.reset_asserted	= xhci_priv_reset_asserted,
+	.reset_done	= xhci_priv_reset_done,
+};
+
 static int xhci_priv_init_quirk(struct usb_hcd *hcd)
 {
 	struct xhci_plat_priv *priv = hcd_to_xhci_priv(hcd);
@@ -272,6 +302,8 @@ int xhci_plat_probe(struct platform_device *pdev, struct device *sysdev, const s
 	/* imod_interval is the interrupt moderation value in nanoseconds. */
 	xhci->imod_interval = 40000;
 
+	xhci->reset_ops = &xhci_plat_reset_ops;
+
 	/* Iterate over all parent nodes for finding quirks */
 	for (tmpdev = &pdev->dev; tmpdev; tmpdev = tmpdev->parent) {
 
diff --git a/drivers/usb/host/xhci-plat.h b/drivers/usb/host/xhci-plat.h
index 91333605c46b..5530454b9fc6 100644
--- a/drivers/usb/host/xhci-plat.h
+++ b/drivers/usb/host/xhci-plat.h
@@ -24,6 +24,9 @@ struct xhci_plat_priv {
 	int (*resume_quirk)(struct usb_hcd *);
 	int (*post_resume_quirk)(struct usb_hcd *);
 	int (*update_device)(struct usb_hcd *hcd, struct usb_device *udev);
+	void (*reset_prepare)(struct usb_hcd *hcd);
+	void (*reset_asserted)(struct usb_hcd *hcd);
+	void (*reset_done)(struct usb_hcd *hcd);
 };
 
 #define hcd_to_xhci_priv(h) ((struct xhci_plat_priv *)hcd_to_xhci(h)->priv)
diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index 6a2716de0f1b..3e954b961bbd 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -198,11 +198,15 @@ int xhci_reset(struct xhci_hcd *xhci, u64 timeout_us)
 		return -EBUSY;
 	}
 
+	xhci_reset_prepare(xhci);
+
 	xhci_dbg_trace(xhci, trace_xhci_dbg_init, "// Reset the HC");
 	command = readl(&xhci->op_regs->command);
 	command |= CMD_RESET;
 	writel(command, &xhci->op_regs->command);
 
+	xhci_reset_asserted(xhci);
+
 	/* Existing Intel xHCI controllers require a delay of 1 mS,
 	 * after setting the CMD_RESET bit, and before accessing any
 	 * HC registers. This allows the HC to complete the
@@ -214,6 +218,7 @@ int xhci_reset(struct xhci_hcd *xhci, u64 timeout_us)
 		udelay(1000);
 
 	ret = xhci_handshake(&xhci->op_regs->command, CMD_RESET, 0, timeout_us);
+	xhci_reset_done(xhci);
 	if (ret)
 		return ret;
 
diff --git a/drivers/usb/host/xhci.h b/drivers/usb/host/xhci.h
index 09fb48780cd5..475d639df0b7 100644
--- a/drivers/usb/host/xhci.h
+++ b/drivers/usb/host/xhci.h
@@ -1504,6 +1504,20 @@ struct xhci_hub {
 	u8			min_rev;
 };
 
+/**
+ * struct xhci_reset_ops - platform hooks around USBCMD.HCRST
+ * @reset_prepare: called before the reset is asserted
+ * @reset_asserted: called right after the reset is asserted
+ * @reset_done: called once the reset has completed or timed out
+ *
+ * All hooks are optional and must not sleep.
+ */
+struct xhci_reset_ops {
+	void (*reset_prepare)(struct usb_hcd *hcd);
+	void (*reset_asserted)(struct usb_hcd *hcd);
+	void (*reset_done)(struct usb_hcd *hcd);
+};
+
 /* There is one xhci_hcd structure per controller */
 struct xhci_hcd {
 	struct usb_hcd *main_hcd;
@@ -1679,6 +1693,8 @@ struct xhci_hcd {
 	struct dentry		*debugfs_slots;
 	struct list_head	regset_list;
 
+	const struct xhci_reset_ops *reset_ops;
+
 	void			*dbc;
 	/* platform-specific data -- must come last */
 	unsigned long		priv[] __aligned(sizeof(s64));
@@ -1792,6 +1808,24 @@ static inline bool xhci_link_chain_quirk(struct xhci_hcd *xhci, enum xhci_ring_t
 	       (type == TYPE_ISOC && (xhci->quirks & (XHCI_AMD_0x96_HOST | XHCI_NEC_HOST)));
 }
 
+static inline void xhci_reset_prepare(struct xhci_hcd *xhci)
+{
+	if (xhci->reset_ops && xhci->reset_ops->reset_prepare)
+		xhci->reset_ops->reset_prepare(xhci_to_hcd(xhci));
+}
+
+static inline void xhci_reset_asserted(struct xhci_hcd *xhci)
+{
+	if (xhci->reset_ops && xhci->reset_ops->reset_asserted)
+		xhci->reset_ops->reset_asserted(xhci_to_hcd(xhci));
+}
+
+static inline void xhci_reset_done(struct xhci_hcd *xhci)
+{
+	if (xhci->reset_ops && xhci->reset_ops->reset_done)
+		xhci->reset_ops->reset_done(xhci_to_hcd(xhci));
+}
+
 /* xHCI debugging */
 char *xhci_get_slot_state(struct xhci_hcd *xhci,
 		struct xhci_container_ctx *ctx);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

