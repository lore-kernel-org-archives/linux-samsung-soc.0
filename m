Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661290;
	b=tT3VRVgFqpnZ2RMd+WOOgBuIQuQpd3Gvv6Xg9p9vUHfMhdx7EQe03gFqhEM15MZ0pkn+
	 BWsNCwRyfqOf2bhkEUBTlgiX+WJd+ICsg2tHqgTKEVgBBUz37eIuktfxbn6M5RdWSTf4H
	 dV20cMCy/a0x13xtIC8i7hjZqz+ThRLfLTgnzgzwRGRTfYzpq6FlAkZ269GupWLqnyz8T
	 mfAtx8bwLfqPrw946RCm16xWjBC1HoCSn23rksnLxHPWJ4H5MxO3LT2dGpfrm9e84b3rl
	 28gqFPaG++/vxLHJHg6+r0yVHFHwn8ncuW5k7ugtEAV0fmw4JiU0900uMdm3veYjMNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=nrjzmQ7DDHOam+I7aJ/oyikdsupTrHiY8Fbw+2HKl7M=;
	b=3Qsa8sjz0dehmvh9yPI6a9mJphSgDTLq3F4BGv4cuM1jpoREicWHewJhKVGdsAuKvrAP
	 e00Jgc7tyhKOiXpGGjkd64DQMdk4Ufv9Ry50yFjhoYdV8BlupwyYN+c3zwGSavcPIi5fg
	 Iv+0rR/nenqJr+HwEjneUndPpYenj4x4sLtWs8uxn5o1aFLrRVYENuCVViPAktNVD35Vy
	 efdaiM1wHBbxuDxAVP2yOtaUN6DlWB18HeaIPDvKGVlgBMTu2PoK8qpX27ijmY+4X53UH
	 QRL68NpxINEsDKY6XHZt/ewSLl8lzKj8tZ2LeZ/XR737FB18zJ73QjWzoEqI+8DQryw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eFSlUgYM;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF16A606A69A
	for <linux-samsung-soc@vger.kernel.org>; Sat, 19 Dec 2026 06:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF16A606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eFSlUgYM
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso2384354a91.3
        for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 22:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797661289; x=1798266089; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nrjzmQ7DDHOam+I7aJ/oyikdsupTrHiY8Fbw+2HKl7M=;
        b=eFSlUgYMKhmdF4FmdQ8ewA/vc+EcSrEKzBUrqozVlEULDGBfky8P3H1YWcS6mFv8uc
         Qv168L8ggOSgOrLdhfRcrHN+vS9SiFDHpwiCls7gZi+lHu+49X9UTDbWHIYTG9cspmF5
         1xNOMGbQ3nnjb4R2PUPxwK/j4Nx7QXD+e0IGWb/QzHID3FbCWpO3vQzfZ9fRwr0WjzTe
         IKE/HLPEe7omjzs4mDRrXvPwRSh2ThJ72NrPMqQAkhjsxY71NVIiIaIRq0ZZdm1Kz6a4
         2DeGGU07QZQTFJGdNll9hKYCV5NZ2JBX/ABciP+Gr6FKY+yUac68HN2ik8TMjjNh/mCf
         N+Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661289; x=1798266089;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nrjzmQ7DDHOam+I7aJ/oyikdsupTrHiY8Fbw+2HKl7M=;
        b=r8zvgIVeJhEJwGlNcguHEUqsnFJ4hOhTV4/tdwI3sU0hpoVtxRfHk0STxIp9rmQlPF
         OrwdJuvwVXJ6cIzxVFxiDRS6k4TwiXN1QnFuCkEUmcwDl8YSEbfX5Vn+B0s3qN6KN4yL
         v2OVVUxoCsIOodOJE2HlR+xcwbtbzKTYgcAIMQOK6Bg602CSxqSjXGXlI1MZXrSbeJES
         LvAm6jUHYOyniM6UOVNZMepMs+/Be68EihM5VQcrm8JPT3TLJpM9/ezBUnAiDCHqap+w
         JFooXd5CWmwyYA02Y5h2GMcE/WKIsNSyJZv94RP/1NaZZra2LdeH0V1QjViv7jKwt9zw
         /fdw==
X-Forwarded-Encrypted: i=1; AL+hErHgAmm6jmbqbpXCU3WZKaNkBhLBgAUJyA1vaVZCFsK1azNg7iVxaFh89DRWchB6fMv5+7qtAet1MGY2i/0NXyX4aQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE3rKhsMl8ekhEIuDwgTSiNYG5zAcA7++7cF67e03FjTcnRC9iw
	NMRh3s+wA7AbXlX3yTR4DiiXntccVrjMyer6BSidmu5WJHKFozTEBQBpo7xv0q1Ck1VgOYB1paS
	mjMwXScs8joDOTlVoeQ==
X-Received: from pjqz5.prod.google.com ([2002:a17:90a:b105:b0:3b8:1f3f:8e02])
 (user=rdbabiera job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4d86:b0:3a0:7261:d58e with SMTP id 98e67ed59e1d1-3b9b68ffec9mr662898a91.22.1797661288774;
 Fri, 18 Dec 2026 22:21:28 -0800 (PST)
Date: Sat, 19 Dec 2026 06:21:19 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1684; i=rdbabiera@google.com;
 h=from:subject; bh=Fe1jALnSYsj9J1GgsQr6wMpgTcXi5eigUsxMRCFtkxA=;
 b=owGbwMvMwCV2m+FPzw1uhYWMp9WSGLLVlGJifgrZLDlZVVHYt1KETcTu8Ae7i8EBjKwC/p+WS
 25581e+o5SFQYyLQVZMkYW75JL0qfC9DhxWxQtg5rAygQxh4OIUgIlM9GFkeFN3M+Vryb4+TUmT
 IKEn0p3/dQ73Pn5We+zdGtcj/yf6H2VkeO4VLHvN3cPj3SUmsaL9oVdf7N/QxLRv8kdD6aob232 esQMA
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219062115.3928958-12-rdbabiera@google.com>
Subject: [PATCH 3/7] usb: dwc3: host: Forward the xhci reset hooks to the glue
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

In host mode, xhci resets the controller through USBCMD.HCRST instead
of DCTL.CSFTRST. Forward the xhci-plat reset hooks to the glue soft
reset ops, so the glue sees the same sequence in both modes.

The glue ops run under xhci->lock here. If they take dwc->lock, it
nests inside xhci->lock.

Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Signed-off-by: RD Babiera <rdbabiera@google.com>
---
 drivers/usb/dwc3/host.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
index 8c38b1119198..4c8aad3c8304 100644
--- a/drivers/usb/dwc3/host.c
+++ b/drivers/usb/dwc3/host.c
@@ -86,9 +86,32 @@ static int dwc3_xhci_resume_quirk(struct usb_hcd *hcd)
 	return 0;
 }
 
+static struct dwc3 *dwc3_xhci_plat_to_dwc(struct usb_hcd *hcd)
+{
+	return dev_get_drvdata(hcd->self.controller->parent);
+}
+
+static void dwc3_xhci_plat_reset_prepare(struct usb_hcd *hcd)
+{
+	dwc3_soft_reset_prepare(dwc3_xhci_plat_to_dwc(hcd));
+}
+
+static void dwc3_xhci_plat_reset_asserted(struct usb_hcd *hcd)
+{
+	dwc3_soft_reset_asserted(dwc3_xhci_plat_to_dwc(hcd));
+}
+
+static void dwc3_xhci_plat_reset_done(struct usb_hcd *hcd)
+{
+	dwc3_soft_reset_done(dwc3_xhci_plat_to_dwc(hcd));
+}
+
 static const struct xhci_plat_priv dwc3_xhci_plat_quirk = {
 	.resume_quirk = dwc3_xhci_resume_quirk,
 	.plat_start = dwc3_xhci_plat_start,
+	.reset_prepare = dwc3_xhci_plat_reset_prepare,
+	.reset_asserted = dwc3_xhci_plat_reset_asserted,
+	.reset_done = dwc3_xhci_plat_reset_done,
 };
 
 static void dwc3_host_fill_xhci_irq_res(struct dwc3 *dwc,
-- 
2.98.0.rc1.299.g237ac43ce3-goog

