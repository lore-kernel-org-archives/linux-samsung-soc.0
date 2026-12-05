Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.254.168.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796478232;
	b=J7/Ju1Kgr+BYxP5zTGCrjYyOCWnOsx8fswPEMxA0LRo3FK3QPfLk7kpMfyb78NO6agx+
	 AcD6gVtP6aEqJ2HXo41k+tH3sbbLBuk2lTWaNMoPBZFHrXCWPsUVhoBg5sdyUO3mnd27V
	 oXl8B5OfYw6vQLhnRO8PbrAVwcCiNfsyeMwkqpfVND87rSZq12psoeQU6bqlkqRI/JZq6
	 Hw9ZQZfvOezwUxNaniaLfsr7hUQ7Zsau2CaDKsOhdDnDJ8K9P4yJQe3aAcxL9w3yBaAeo
	 XGxIjAdHa83B3nauvKrvAWq2Oy3p1JPjzL9yrj9DJjW7IljYTRDF/eVic0V8Mf37caA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796478232;
	h=DMARC-Filter:Received:Received:Received:X-Authinfo:
	 X-Hiworks-Remote-IP:X-Hiworks-User:X-MailFrom-INFO:Received:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Aw2Nfbs+ntbeEMmDaafL8ehnzABOKGM77IezV3lfuQI=;
	b=NScodUJpV0qTv3B5ERnYrhxTkxZk7EjEdGqlK2o3rgDanrs9jG46d0ioWzyYNFaQNeMQ
	 5Ze5Edv5wIRblBFn+kMQpdJMtQPnuAaZTgxuMrhe22gas211sygw7bJ73S8T2eeoWgehs
	 qAe7IBF0LX8Pxkr9H9RgWkqHYo5vuI2iZbmoXV3rKB6Q5vzlQdqg5XTMmIzGKJ2epIzAv
	 szvIFIjj6OEok7ettimaHHYb92mDwngh7pJ5Hytx7aQoh/fywUd9c20uvmnP/mcwlrI7m
	 0P3SJ3DhJPcSkH8HXwmi3ve0sPcLJr85sqfsgyNwINinSvycHXTjoXoEsUanaKaYdYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nirvanahyj.com;
	spf=pass smtp.mailfrom=nirvanahyj.com;
	arc=none smtp.remote-ip=121.254.168.203
Received: from smtp4.hiworks.co.kr (smtp4.hiworks.co.kr [121.254.168.203])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03AD8606A33B
	for <linux-samsung-soc@vger.kernel.org>; Sat,  5 Dec 2026 13:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03AD8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nirvanahyj.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nirvanahyj.com
Received: from hi-smtp-node2 (unknown [172.18.0.2])
	by smtp4.hiworks.co.kr (Postfix) with ESMTPS id 4jhV270DYnzfp11V
	for <linux-samsung-soc@vger.kernel.org>; Sat,  5 Dec 2026 22:43:43 +0900 (KST)
Received: from hi-smtp-node2 (unknown [192.168.71.87])
	by hi-smtp-node2 (Postfix) with ESMTP id 4jhV266wnwzQLN7J
	for <linux-samsung-soc@vger.kernel.org>; Sat,  5 Dec 2026 22:43:42 +0900 (KST)
Received: from hi-total-node2 (amphora-3294b420-308a-4b9e-8a1d-bf25580dae1f.openstack.gabia.io)
 	by hi-smtp-node2 with ESMTP id vsiticmrc634boff;
 	Sat, 05 Dec 2026 22:43:42 +0900 (KST)
X-Authinfo: HIWORKS SMTP authenticated <nirvanah@nirvanahyj.com|114.203.237.180|nirvanah@nirvanahyj.com|261205224342_6643571495>
X-Hiworks-Remote-IP: 114.203.237.180
X-Hiworks-User: (SASL_USER) nirvanah@nirvanahyj.com
X-MailFrom-INFO: <country_code:KR|rbl_level:0>
Received: from localhost.localdomain (unknown [114.203.237.180])
	(Authenticated sender: nirvanah@nirvanahyj.com)
	by hi-total-node2 (Postfix) with ESMTPSA id 4jhV2535WfzSqQry;
	Sat,  5 Dec 2026 22:43:41 +0900 (KST)
From: Young-Jun Hong <nirvanah@nirvanahyj.com>
To: Henrik Grimler <henrik@grimler.se>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: Re: [PATCH 2/4] clk: samsung: exynos5420: add VPLL rates for 650, 700 and 750 MHz
Date: Sat,  5 Dec 2026 22:43:40 +0900
Message-ID: <20261205134340.2439865-1-nirvanah@nirvanahyj.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201094226.GA817@localhost>
References: <20261201094226.GA817@localhost>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Young-Jun Hong <young.j.hong@kaist.ac.kr>

Hi Henrik,

Thanks for the feedback.

You asked for either a reference or a Samsung ACK for the divider and
multiplier choices.

I do not have access to an Exynos5420/5422 user manual that documents
the valid VPLL operating range, and I do not currently have a Samsung
ACK for these settings.

The values are not new numbers. Each M/P pair comes from an existing
Samsung PLL row already present in the same file, with only the divider
stage being adjusted where needed (the 700 MHz row is identical).

Specifically:

- 650 MHz uses the same M/P pair as the existing 1300 MHz PLL entry
  (325, 6, 0), changing only S from 0 to 1.
- 700 MHz uses the same values as the existing 700 MHz entry
  (175, 3, 1).
- 750 MHz uses the same M/P pair as the existing 1500 MHz PLL entry
  (250, 4, 0), again changing only S from 0 to 1.

Like the APLL and KPLL that use `exynos5420_pll2550x_24mhz_tbl`,
the VPLL is also registered as a `pll_2550` PLL, so the output rate
is derived from the same formula:

    Fout = 24 MHz * M / (P * 2^S)

The registers were also rechecked on my ARTIK 10 board. The VPLL
register values matched the table entries (325,6,1 / 175,3,1 /
250,4,1), all three configurations reported PLL lock, and 1200 GPU
OPP transitions under load completed without a lock loss or GPU fault.
I reviewed these results, but I agree that this is still evidence from
a single board.

For context, I previously worked on products based on the ARTIK 10
platform, although I was not involved in Exynos clock or PLL design
and I do not have access to internal documentation today. The
references above are therefore limited to the public kernel sources
and measurements from my board.

LinkedIn:
https://www.linkedin.com/in/young-jun-hong-09101922/

Given the lack of a public user manual, I would appreciate input from
the Samsung maintainers on whether VCO frequencies of 1300, 1400 and
1500 MHz with these settings are considered valid for VPLL on
Exynos5420/5422.

I will hold v2 until there is feedback from the Samsung side.

Best Regards,
YJ
