Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608239;
	b=hLXBDBiYMwjWucsjW50xY93dI1pknLE+OB4J9O+KO0WNls5bZSzbLrsRP9HvW0nfBzb3
	 W0yFdxyp3fQFDnIICa9w2qbfE5DE1CXFeBTbJ9DH1WvTBe82GqwaaqdSoLbWxxSSNr+FV
	 aFiFkAz8iZZIhV1EZFOlJ/zQKYDt4WIN4+ej+KeCKqhEadSjevdmehC/I6LLkWoD/Apx0
	 +GTSUMmHYtOuW4/3PXjX76gNn7i0ZnRH4rZzPMrkrqqLu0jYoznXPjM2MaZ76i1IHGZJQ
	 YMJqeJh3saw1n7fP+F76x4PCFehw/HmCMgLB/flVI0HDw+MvLBtL8FoAu7YNVqnMTvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608239;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=e9YRTsVb20/Wf4FbZ8l+pZId7ZXSzBUWLTfOZMX37Bc=;
	b=tSdlzdHMzbym4W9dCh7Opt8ierN14aYsUnkt1NRA3KjpkABK0YqC1YSozj9gCOcCXqtt
	 Xffs0r6CJog0WSJ4A/D8ndKQtxHaug7fB9gG/+Hdl7+i4fUutLwUH7dCEVmoitlACZDSm
	 H7M+QnN5Bikqb3n9u3WwmJeRF/Fe9jNV/afYd81sXeSByrSXTZShonSXYX3LpiGbhjKal
	 k+nsMeUjYU2D3S70CNW2w4OTD0l6Lbk7vKz/L5YlbfynD610nW1dza5l2lx5Yf3LpebAH
	 uihJdIBa9pQKPmOrDycWKPs7cQRu3sdBkVxDms2oQeGWRAMLHCkb/BQuIoBb9gWntPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J01QOA5b;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Qb6xzGs3;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E39606A32F
	for <linux-samsung-soc@vger.kernel.org>; Mon,  7 Dec 2026 01:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E39606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J01QOA5b;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Qb6xzGs3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608237;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=e9YRTsVb20/Wf4FbZ8l+pZId7ZXSzBUWLTfOZMX37Bc=;
	b=J01QOA5bxfWNf8yAQe0vpSO565mppfsmSK5M5euf/PPNLZQONdAq36JZIdlYzvog4+fsnG
	YZ1hWkvN1DHskWfOEHYGKVHo+cMnQKwr8/O8vRzguu35S9G/VgcfGE9/V05fF+yrn3z5//
	UW5wldtMXm8zZidLuhkH3HJgIPf8oEQ=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-147-fkgK9l2sMJSXNKQWWFZ9HQ-1; Mon, 7 Dec 2026 01:50:35 +0000
X-MC-Unique: fkgK9l2sMJSXNKQWWFZ9HQ-1
X-Mimecast-MFC-AGG-ID: fkgK9l2sMJSXNKQWWFZ9HQ_1796608235
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2005ce21so500117985a.3
        for <linux-samsung-soc@vger.kernel.org>; Sun, 06 Dec 2026 17:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796608235; x=1797213035; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e9YRTsVb20/Wf4FbZ8l+pZId7ZXSzBUWLTfOZMX37Bc=;
        b=Qb6xzGs3yl1u/EpZg+3RX2P6H4MoWPuyTWKkfBdwmarwWbA0xx+bX0DU4CFoWBXqdW
         y1SFxI240pBfCzwE5ghHNF+j/qP2atPcSfHTOuDs8D+Gz3lUrf6QjrbqbyQrnsJHQbwP
         QUZchVXwN/Jafj+iOb/8n/YfPe9sL7YjivnX7GZ8jBJlkgyDxHv4xnvV+fneurqzoI/2
         Nk1K3BfUodUWJmiqCo5e8rC8sFCzGfdrAVFhtpw1lhAJOwNOIcjOjyd67PQ2xlr3zd62
         XtAFel/f/U02zuPK72TQe9kSnqShnsWkd01b+TqUrh7xWkbxaRXzt2tZH5JfMB2h4Y1A
         fKTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608235; x=1797213035;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e9YRTsVb20/Wf4FbZ8l+pZId7ZXSzBUWLTfOZMX37Bc=;
        b=GOQDj0OqP6C9gcB6fW6RixKqat+en08Lh7vub7ZKQq0eBKMuh94Rw+wIFq/EPOeK9N
         95fSe4KQzGB9GzLmna4UAONnNn0Layb55gigmFh1+phztroqaxDhR0Q+s5ML9ycQf4V6
         NT/YiquRPzRdpuTISlM2g19FKnRS7CHfe4xeOl0uOi9klxifs92ihqhWzCZ1aEQrS/5+
         IR/i10Lj70iXE8f+UbV98gu750L2Hm2jn0p+YZ90UnV0EhOFfxSuc4K7boQyjLJemagK
         B5+WPaAE3lYAd8mpMjwHIy5xSYZpYHbjkiQW4TodMUv2Rg2ncBgtydfr6jUO7NE1grLZ
         7vqg==
X-Forwarded-Encrypted: i=1; AL+hErE52CNN7O0+BbsEERJ4XcGwdXEQ0q05AEPtlCeY6abm0wfjbcpE/TTMBvhtbIgdYCgUaMDeFCnz68WI6xzuKrlI6Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9OtPYFMbrTLkeBJ7qTY883sINaSftTfu87rI58X2de2QS73pOJ
	0l/+G7Jd52d6KvLSbmUxP2eizOA3PjbUe8soHNe+r9H7Q+jT98jG1heTjVz0knsBueof4vQf9gW
	0fHmmUwUhIx/2RhgDSIvpp6acO60o8ZNCPgLNFFNr8FHBcqckRsB8ZHZBhUuPYAKNnleMHLRy5v
	ld/ZCRab/G7QfH9aFYikK3B167bUfHcIGdh9C9RshlPOps3RQE9Y7kDbI=
X-Gm-Gg: AZFdTZfYxZdJlJVl90CTwUYgvEJ+UwKmm6bOOCc0p633bbpPZA0aqO8KAksCpLjr1EJ
	hs2ljW6dhb16pf8S0t/ZPpVaFscmLclS7MIm4pIcpAJp2DbCzkzKw1eicb8K7lqfaH9wvJSkLcU
	dbaBLTwYpjg51yAwQnWCjd5u184OVT2ysGG/bDs04beS1g7cg/Ela2wvreGsGB7OTd4LdIGkRyP
	LQGe+1GF5tt61KtACBEf7+Xz3e/wjiiWl8PEE/+eP4Wsze2Y9Xb+pYWFM7H5QTi4aTIWA3sPPhq
	4bC0jJZc3WwtxrxM3VFu791nsgpCjhCnaObYY2fkqFG2GyKtePz7GUGk/XaLEsGJo5TM4TSbYBd
	VLDE0lrVLHINQelf0kbNnV7qeO5vHBUqyvh6k+2Q1uzAggwUE+8HqnFNJ+k43AHq6MuCdSMSLnn
	fIpPrALUFA0R5g4yv88kBuBg1w+xYG9VLXRT4jBlGlNl/gV9TcgSwsAE6h
X-Received: by 2002:a05:620a:4591:b0:949:9aab:9fc1 with SMTP id af79cd13be357-94a8279b69bmr1341794485a.20.1796608235085;
        Sun, 06 Dec 2026 17:50:35 -0800 (PST)
X-Received: by 2002:a05:620a:4591:b0:949:9aab:9fc1 with SMTP id af79cd13be357-94a8279b69bmr1341789785a.20.1796608234551;
        Sun, 06 Dec 2026 17:50:34 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:34 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:35 -0500
Subject: [PATCH v4 2/9] pmdomain: core: export genpd_sync_state()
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
Message-Id: <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1952; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=yXFPrBxlJSwK9J2J3LHM/kbV9arY64DEMfHMDPTU/N8=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK4oJR5PuX1EnO2TccBNpd2THu+9IvbUlT/s2qzMx
 0sm9s3Z21HKwiDGxSArpsiyJNeoICJ1le29O5osMHNYmUCGMHBxCsBEzM8zMsz+kfBh7cXDZjbz
 8mZO9599psbmVvUF+9yEmLVTnE/1MEQy/NNynqbH6N43Jadi49lDm00Kc35OW+KbqMhZccb9w9O
 da7gB
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

A single device node can be a provider for several kinds of resources
(clocks, power domains, interconnects, ...) at once, but the driver
core only allows a single sync_state callback per device. In preparation
for allowing a shared sync_state callback to be installed, export
genpd_sync_state().

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/pmdomain/core.c   | 3 ++-
 include/linux/pm_domain.h | 3 +++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index 964e44c2f78f..fb40827895df 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -2780,10 +2780,11 @@ static bool genpd_present(const struct generic_pm_domain *genpd)
 	return ret;
 }
 
-static void genpd_sync_state(struct device *dev)
+void genpd_sync_state(struct device *dev)
 {
 	return of_genpd_sync_state(dev->of_node);
 }
+EXPORT_SYMBOL_GPL(genpd_sync_state);
 
 /**
  * of_genpd_add_provider_simple() - Register a simple PM domain provider
diff --git a/include/linux/pm_domain.h b/include/linux/pm_domain.h
index 14e0e346c610..709f53bd63e3 100644
--- a/include/linux/pm_domain.h
+++ b/include/linux/pm_domain.h
@@ -340,6 +340,7 @@ int dev_pm_genpd_set_hwmode(struct device *dev, bool enable);
 bool dev_pm_genpd_get_hwmode(struct device *dev);
 int dev_pm_genpd_rpm_always_on(struct device *dev, bool on);
 bool dev_pm_genpd_is_on(struct device *dev);
+void genpd_sync_state(struct device *dev);
 
 extern struct dev_power_governor simple_qos_governor;
 extern struct dev_power_governor pm_domain_always_on_gov;
@@ -437,6 +438,8 @@ static inline bool dev_pm_genpd_is_on(struct device *dev)
 	return false;
 }
 
+static inline void genpd_sync_state(struct device *dev) {}
+
 #define simple_qos_governor		(*(struct dev_power_governor *)(NULL))
 #define pm_domain_always_on_gov		(*(struct dev_power_governor *)(NULL))
 #endif

-- 
2.56.1

