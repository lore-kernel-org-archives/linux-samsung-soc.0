Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608256;
	b=Jx1xHxnh1qVK81eFg5gnQzRw+lcm46iNSDqchTrVUo3zHs5vImNnlox5aYsd20boFO1a
	 0VxpRsvWoI8aX0OxV+rHT4Uxc2N0bEXOuqHj7voIvwh8srysNPvowpCBHdsdHTaKdXj5t
	 IcuxqX1CYVmI8Kr+yHJD0RDEuhGBlVP5+4PpZVstTpZ5rQ5SPvv1pRlqhUwI5lN4uhjYj
	 mPIyXxyAKqcp6EpfaH9xPeggZ1rkunzJpUOENV5mlXs0fBjtUgQU00zMnSLsBmuYiBdWV
	 CrL0gxy1Y3y46H2p9fS6IFilYloPKWMJb4+ZFb5A2R7D5kFnpxPLvRXPXLXGsJRXRbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608256;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HNyr6X2haR5CJaoXb8/PdCYxYwCxqx6EG/HzkV0ZAf8=;
	b=DDIL25xnT2umeyhemCmaM7Hgi4KYbeJh0F1ULiLnwNMXv5/CcBteDbLM1QXzDsG94BeM
	 /Y5f3LWHINLkhAxXwSoUFGsdmvttwERcbx81R6Y+z89KB6V6qDJ/o9KdgsZEV1EdV30Ij
	 zNV5MPgVOlG0nv4JHgR3RX065FMVV7wiZziB2Cav4i2RRtFAfReHTCWHWkt1iJ7S0grCk
	 k6BI2yCSClehvf9SgBnmpfi2eWAd3FxnXWjeJjiYuB1gOgMxurJFQFu0HX6ccfuvZTQoo
	 fdSUPZfh41ZoV0v6nVWsb+bESvkp4X2TapZZ4coOKuRS0WUoudRuAVEKmpunsV+gIdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N7pSPlWr;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rebWe2c+;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E07C606A685
	for <linux-samsung-soc@vger.kernel.org>; Mon,  7 Dec 2026 01:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E07C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N7pSPlWr;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rebWe2c+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608254;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HNyr6X2haR5CJaoXb8/PdCYxYwCxqx6EG/HzkV0ZAf8=;
	b=N7pSPlWriTnGCdWsNgDOuttDTejzMMof5PC5sp7mAuved9vVY28uoBURL3LoIhrLSJUnhw
	fCZLJVNYX+/FPQwCM4k7bem0EWAHsDo6VtSs4gupSNphil4G6G2t6JjUyiay/Ue4SG37Qo
	xzoSdpVCYiFIRM7VuE2F6q7P4NDm+D4=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-120-VCfhh5vVMsyf-BCsoEMW2Q-1; Mon, 7 Dec 2026 01:50:52 +0000
X-MC-Unique: VCfhh5vVMsyf-BCsoEMW2Q-1
X-Mimecast-MFC-AGG-ID: VCfhh5vVMsyf-BCsoEMW2Q_1796608252
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f5844cb60so508562985a.0
        for <linux-samsung-soc@vger.kernel.org>; Sun, 06 Dec 2026 17:50:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796608252; x=1797213052; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HNyr6X2haR5CJaoXb8/PdCYxYwCxqx6EG/HzkV0ZAf8=;
        b=rebWe2c+uxLbSAtlAiuZk8cx76P7HBk2VdtFLEGkGE9q8arLgNJ3CdjlCrp2kxSOor
         DtMrRXCN0/Uk7xrRmgMqpmNk7pp7aek7S9ij6zxnvPET3k5tM8Ze4ylqHRiw2Xe2UkJj
         m28v9zp6pRwCF5/RxUKnc123VReU3oiG0gfPOphnSF0bmI8cLkIGJv/HVwaDkD58wo/+
         hbMc9U+iWRgx/5D2W1u5oMXTpoV/RM1WKTCp2W7qTU5+5qBJHJ0G2iNZQPlaRF+Ol399
         7mWrcUz1feF2SVF/1tOvJuf/nxAESUSn/DPGNRbt3imm/sfGkWRXweLC8gfLyGU/qRx3
         AVsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608252; x=1797213052;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HNyr6X2haR5CJaoXb8/PdCYxYwCxqx6EG/HzkV0ZAf8=;
        b=LtM50wXwZroHxM6f695RcEc1jHH9RBaH1xFpn4P2GN4fMfeJoSFgAwsSUC3dowvO93
         S/Ox1agV8dEgwWtAeAc3r8y2HQMmJfnx7h8br3qC+xhSKGxfWRnnUon/M6WHsK8E+hRe
         BdPzJo3reE15y8v5NrieBdw7j++ZAiZVOBOhLryjxmvNjpPb8zJx6/OkF7xS+iHp3yuN
         cnb5z30m6y8+kc7D2Kc79FlrvrSdekxV9GzDJtRzPngThnwMIeKGI7uWKxnGLHKWPeIM
         oyAoNnwmFc9fy111fWBgngbnVuTj6QuxFUiEpVRexlEzY8YNeVEumviiTx+53bwVktOu
         Veow==
X-Forwarded-Encrypted: i=1; AL+hErEOd/pYnV9EovKtrSfOY1ULpiMEhyuWtuD+nwqkgsb3jRRGz9/x0IrqJ7aRZgOEGO9nah0OpZRZPgm3DgWyCxXqmA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/W5uApFDwTXOKozuT63HTpyx+H7UWReKNd2PqXabZ7Y0f+KM3t
	k/r1zx96ee951vdgZDgVdNvS3/BggzZJ48dKwGpg1kyCkbUZHxnFDM9Xutds8Ce/DsGSpY5jcCa
	oqCwfvHdpL00U30uZogDuH5Mpy4EYM6gFynPm6+CnG78Z0zPB40ZrHm5FgPl6J3KFXOaBKnc4up
	cytxZsf4uEFE5IqvEzlStnFVB65/tQofQ79zkgCRD4eqPv6pdQ6NhmHPg=
X-Gm-Gg: AZFdTZdMsz1SgJor+FD7jFydei7FXeVQe589GiCW2dXruyqMQHmPAaiX1j0Ca/Hnd6t
	eMWS6PTzCqzojUzvMWMc0ta7cZJwoTOpc+pEfpgScKWJBzbpZsxDOhyBwBtlTH7ccDj8URAzKXp
	Uwg1QclpJanUtADyfm0sP7GJGd7qL7NBKQVheGD4Pnc3Liq8y+hibWsS0CSH/2F5tZi0pdDPrn7
	noj7DPn0AEjCnMPVMOuJgW+ZNTmanI7A3I0AWKRWZNhZEVBAK/M3L3uEpWEHRstSdJ96ggIjDSc
	V4Pl8Jlj0whlXTlHciBnmBgWhriitmDph8hGz8qJGFRXQK6RsstZPdah6BLlEjLVdtpOFklDvGf
	Q1K2PNHhn/vcYrlyqDvmMRd/OYx63+Dpesc8O5Q+svnjD3daiwn72c3E9ZIngHbfjNp3DDr1jYI
	6oFJP+zYOpNTEyuiDwNS9PXwEw8S3XXbo5Eg10y5E8uNWmUzsS4zHcQBY8
X-Received: by 2002:a05:620a:4515:b0:93c:290e:9e9c with SMTP id af79cd13be357-94a722b43cbmr1801602985a.16.1796608252179;
        Sun, 06 Dec 2026 17:50:52 -0800 (PST)
X-Received: by 2002:a05:620a:4515:b0:93c:290e:9e9c with SMTP id af79cd13be357-94a722b43cbmr1801597685a.16.1796608251634;
        Sun, 06 Dec 2026 17:50:51 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:51 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:40 -0500
Subject: [PATCH v4 7/9] pmdomain: core: use dev_shared_sync_state instead
 of genpd_sync_state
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-clk-sync-state-v4-7-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 =?utf-8?q?Artur_=C5=9Awigo=C5=84?= <a.swigon@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Maxime Ripard <mripard@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, Brian Masney <bmasney@redhat.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=1510; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=uzMHl5MZyKtxr8gPOgJr2tVyJj0W4Jbqx/CGS2v45oA=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK7/ufFkmQZzsfiibaWbGtV3WG6u/37k9ayZq24cP
 8qV+fZ6eEcpC4MYF4OsmCLLklyjgojUVbb37miywMxhZQIZwsDFKQATKfZgZHjXsvTvBwFTTXtj
 vVmzbd5GeS18cPGT86efVYr9S1iv8QYwMsya5XZ9NfPbhP+fHRoYZ7HVTzynnHhGPe9dBec9P/a
 lkVwA
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Set in the core pmdomain framework a sync_state callback of
dev_shared_sync_state() instead of genpd_sync_state() for all pmdomain
drivers once all consumers of that device have probed.

dev_shared_sync_state() is used instead of genpd_sync_state() since a
single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core only
allows a single sync_state callback per device. Rather than have each
framework install its own (mutually exclusive) callback, the clk, icc and
genpd subsystems all use this one shared callback.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/pmdomain/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index fb40827895df..737ee89f849b 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -2816,7 +2816,7 @@ int of_genpd_add_provider_simple(struct device_node *np,
 		genpd->sync_state = GENPD_SYNC_STATE_SIMPLE;
 		device_set_node(&genpd->dev, fwnode);
 	} else {
-		dev_set_drv_sync_state(dev, genpd_sync_state);
+		dev_set_drv_sync_state(dev, dev_shared_sync_state);
 	}
 
 	put_device(dev);
@@ -2890,7 +2890,7 @@ int of_genpd_add_provider_onecell(struct device_node *np,
 	if (!dev)
 		sync_state = true;
 	else
-		dev_set_drv_sync_state(dev, genpd_sync_state);
+		dev_set_drv_sync_state(dev, dev_shared_sync_state);
 
 	put_device(dev);
 

-- 
2.56.1

