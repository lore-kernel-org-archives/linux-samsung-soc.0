Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548829;
	b=01f2El4W2QYd4fZMqXZ8G1LpuP+nlvhrfAKdPcI9ipALa7qUK+4+HiQqazH8WYkH9NoC
	 wRi8ufZvBnGAynRegu65syhcq2cUUWU0WxC+mVl8BMiDTt5U8+HRBqFZVo8rdHqVlnhjk
	 /4yLLFFsNWRw3gfgJk1Hl/m4lB1CAtfz+eOqoDjsaM34ZMV+UUafhjUezimN5hiqYZL2k
	 GF33WmAfovdzvSBmvNYj+FPOk2blgCxKuKiLnD32mhO3agnLndlszCanf6+2sO5lnriiQ
	 ix/a1cRMWIfQJ4OAd6GOhpFggrs6yDpBrPH1r2wXpNU8n3max4pFce9w3a9t2i6CAyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
	b=BmkcTln/H6cVX4UrqTEIqE/FAqeBbCAXkSESEq6uMoFCkXfb1UKvok0LYL7gZL1RUtfi
	 9CmZCcQaEPqPZHibnju4+KTqjCwQsWmPZ+45eHe/f2vsl6OnYzpFEV9PoUeyorWEa+jS1
	 VC6JPEJ5Rx6k96rBY5kkjep9/unaERVIjVK1GyfkZ33pJQQfldeObCrK1Swu+yOXWQHLc
	 cJvwv5RjEO/z2tqIxaVVtRBN8/B3wDlrlp+aVzg4cOkLUQ0Y0vguIbVTf4DZg/zQ/TLQK
	 Y7+wnilnMLe328N4ZdXGT5ey9plZtPMylXDuaFTulColOHlj9EYeJJsO6xax3YHYXkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="BL9/lGml";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXR5EdKG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D465606A68F
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 12:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D465606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BL9/lGml;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXR5EdKG
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkaWZ2931439
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 12:53:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=; b=BL9/lGml4/oWgZ+v
	BCqsjtawE3Fdc5sA7brgstwyg0E1muz3PqpkMBr1VwB5OW8c0J2BeU6DzAPjvdKf
	LLRc8dku+eObq09TmneXFTb6m9FD6ve9g/HtOLBq3V5s8ioiPYwozOcYD/R5GyB2
	GsVz1qrgnLs0k8xbF814jT+NOf2KT49GBUr50r9W3VPiDaGEDxZDHgmIq5PMXO2e
	YqDJrLhjYmRVIWV7viHQTuW2lP59wTrTI7D4mtjV2NeLH3jBhmX8TPmHO9ZzoLof
	QS3tShhwLMryIQ99aZd4IKdgsOiHncmMzaEZzj3IJj0rp8OOvWu5nEZ3MPlyT0mv
	xNBDDw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juy4qjc9c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 12:53:47 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso6796430b3a.3
        for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 04:53:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798548826; cv=none;
        d=google.com; s=arc-20260327;
        b=s3urYR5eehnFrtFwz7xIPdNW2JEYUfsiYv++gc4BSAocQBd0LwRojN0ob2LYd23VR+
         7unwnI1LqmlUqBamqQxWEJwEIeg8OXzyATpbJYawvXIikeK0p0SHEOd3VZmk7UbkJDRf
         79jKORKXIc5tNsbx5nveIoyx30yVzRQ4TdHJaemi88cBTf1OocqsFkuoPicWiikqDj1m
         RGmnnfDeYsM5ABHApfiCTt6Y043tUOgxf48MPLJpG1M4XYruM40FNn/MnIfmWh7OLsMs
         H1WPMSrBahzMPDEm49zSjncilx8m1PjSeGL3LzJ3q2niBA6vbVmIWF/DxFI/ttu9C762
         O2/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        fh=Qw+cP23IJ/AuB5gsCCS5AY5O+EvjsEBy+ECGQLh17f8=;
        b=D03DqLGDU99gDUb13CRCG3SIa0XU/4EGT+pAJF8zPUIWJ5QM2cZK3ifSbk5nf9LaO1
         /Adufn9FODKMxln+bdrGuaaeZa4fh80j4JdBmwVHMnhopzySycp66Gauz/X1sxZQLr1C
         4pAUAsogy1pyue8zzqMTIDmcJqjuw2Bt1TfXM+p5pabHInotd9h4mlpWB7Aa9PJAiNpL
         VmvXx8i5fYQoYvCsrlhvBouwLxN3pFYL0qfXLkSbhQUATs+JW0r4AeG+uxfPPsRjNUZa
         /J1UWFuQa85BQzGWA/233pGqP+G2UakRWR8JcBE7Df6HWFlrgZxukn5qQAlw7osnEkEB
         Yspw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548826; x=1799153626; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        b=XXR5EdKGP0Oyqn58IjcXpL8UT8TVaYDFvaCh1R88oiE5fMNXt7aLExXNPDoUYamYcK
         rHCoiB21EzaCqvLt0VdC79JiHfg/TcT5poYyUmaM8L5e3HkHklt/SOqNlTTMXgZ2VgNT
         zy/EXzQ6j5LvynGEsXpPw27nswBOtYPcXbSpDqlPMILoJ75lGccBqHlrUnxUkMk0NAuk
         1CJtxAQX2/V1fYVx4peSt0q0KjQbLLTFJncDXSsg7hJJjK9DItGw2Azbi94awHEffQaw
         Vw/7b2tC3bNJOfZIC8LPIcxLAPAtCU2KIoiI20qCWWE6L6pssEKjbDCzmK4D85oorq/I
         IIjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548826; x=1799153626;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        b=XGTAaZkPHL4a/nOxm0oFiERIh10qWQVdApRJJ67hBJBgvXlojIYv075PM27Zhfwft1
         +E6yRCdKrLRJW73XRa2XaRfBqpfCKqW9auFSuSsj/yITwZfTgiq3JBlIvvciv+FIHwZd
         I1wpDvKeB0mIRA9micZtNw5XopeclLPskLpGf4EjZ2H8YsG/jrZzcPmrKpRzodd0KOWs
         BG7bfgWDnJ+bXQU4o2/koq8RmVcfhJBTbp/QGq68g4Li8AhTlxX9JIn1oy5pB0Ib8UI/
         0TQbMjE6iH6ym70uNA8mlZ+tmLHjHa+ZWkuYP3/Be2WAvQcSZBO1AiRCuzI9vVPzANNt
         +tgQ==
X-Forwarded-Encrypted: i=1; AL+hErEDS9Z9l3tTs9e2cdNB7FikoDLqjqeRa4rwjKYT9jL0VFbXvZNbpfTlciWpckLfO4m64czDFG5UwQ5Eyl7xe6yQ5Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHDDifOGdGhHIzo/5q6upjE3eoH0Z6YyV1zEC1jtRNNxsNPPS8H
	fo/f1CvOjqVWi+knuBoPcp4WUnThZ7FvZkq3/+D5aJnqsLHOKr5ZSavWZcmKjHv+wsxD59HLp9c
	R7xT7211wM2vJcqsCj9crohjYmxeMoCaqlqLjKVtyvTL2AhPTd2CHQ+K74N1dd5jkNnqM5cQwHi
	ctSJ4Q5pqHDc+PhT0VBSlab1HMpUEXhht5c6RK6at/w4y1t7TN
X-Gm-Gg: AZFdTZchcaRRSNJxizIQqfKjbfFtnnOIrHe1Y5ffgrlGnlFdWx3S7JOoJrQESyBgvD1
	p8EQmntRo+IPVXjXJWuZABbOitez0T2o0rw8U439H0XSi7n4qFWQJ4TVWLZRzOXnykgbcQIHopw
	njDHWANxFKjlxzlT4SymhwbDIS1agz3IvSnCn6UG6DsfmeSTc2zpX08JKRu+3IHunxXaeN
X-Received: by 2002:a17:90b:1a8b:b0:3b9:ba01:b91d with SMTP id 98e67ed59e1d1-3bbbaed1824mr14867479a91.1.1798548826184;
        Tue, 29 Dec 2026 04:53:46 -0800 (PST)
X-Received: by 2002:a17:90b:1a8b:b0:3b9:ba01:b91d with SMTP id
 98e67ed59e1d1-3bbbaed1824mr14867437a91.1.1798548825657; Tue, 29 Dec 2026
 04:53:45 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 13:53:34 +0100
X-Gm-Features: Aa3M54q958zRL9DSI1W4-KgUD6lECfLxSati-5axsD65XxwXzNUXDGwOI4A7yyo
Message-ID: <CAPx+jO_-TgrvuSm3E743ZiG+k5s-GyvMgtLOXJZ3bem2LtS9ig@mail.gmail.com>
Subject: Re: [PATCH v4 2/9] pmdomain: core: export genpd_sync_state()
To: Brian Masney <bmasney@redhat.com>
Cc: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Russell King <linux@armlinux.org.uk>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        =?UTF-8?B?QXJ0dXIgxZp3aWdvxYQ=?= <a.swigon@samsung.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Maxime Ripard <mripard@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Sq8Fe/O0 c=1 sm=1 tr=0 ts=6b33ad5b cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=20KFwNOVAAAA:8 a=LhkHyE_8kmBUCWTFjpAA:9
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: ISZnDiemgoZnZcvd-IMWAHVLH4utej1g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MSBTYWx0ZWRfX4vzVLd91dODe
 b5Mp4POcLBqb2HzRFW8XO2feRidZZqCSRYMuOs5PX0vPGrOIf8At6/Nrw1jTriluP9Vxe2bXeVQ
 lVRRXEpW/HN0oauUBeKBArvenER5uiRS8MrkdCYenbMMz4rm+AM3FLoWbAnNRGLJQOLy8KXN9JI
 vhKgThHWgN66Fvl0dPD+GvG6OkD4HGtEu+sMzJhdgwvegjWNCYaX5K5Ap6bIYjRheYpXaTYTQMI
 JI+z/0Itm7mdqMEu2KritE0+Q/mydm955SSxyzkdR55q92RoEp+bvUt93+TLaxZeVPi7xrgkQFI
 HoV3ZkAtoXbTRBBbD6b5fg8XjL/P5GjyYWZe9MU6KL8y77MXyH0IYMwT4S9fVClDtUTFpgDPpPd
 ElC7gzt5gqs7Xmr5Lm5pZUqksHdnmUePdEW9+57LQQcQd9R4y/BpmKIk3P7Zc7cjeLiBIexUlKI
 hMViiy14I+ZsScLnfeQ==
X-Proofpoint-GUID: ISZnDiemgoZnZcvd-IMWAHVLH4utej1g
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MSBTYWx0ZWRfXwKpNLK5VXXIj
 SnZ5qzFVskjKXghT1O4CYAE/hex3Kc/KfcoWQ/FUn6bk1Ga/BrY0ciyi/LPjpfHW6wjyWL0flQy
 KDNR48YmI413ZaY9RQoOyT2YwKbDjTM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 adultscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290051

On Mon, Dec 7, 2026 at 2:50=E2=80=AFAM Brian Masney <bmasney@redhat.com> wr=
ote:
>
> A single device node can be a provider for several kinds of resources
> (clocks, power domains, interconnects, ...) at once, but the driver
> core only allows a single sync_state callback per device. In preparation
> for allowing a shared sync_state callback to be installed, export
> genpd_sync_state().
>
> Signed-off-by: Brian Masney <bmasney@redhat.com>
> ---
>  drivers/pmdomain/core.c   | 3 ++-
>  include/linux/pm_domain.h | 3 +++
>  2 files changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index 964e44c2f78f..fb40827895df 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -2780,10 +2780,11 @@ static bool genpd_present(const struct generic_pm=
_domain *genpd)
>         return ret;
>  }
>
> -static void genpd_sync_state(struct device *dev)
> +void genpd_sync_state(struct device *dev)
>  {
>         return of_genpd_sync_state(dev->of_node);
>  }
> +EXPORT_SYMBOL_GPL(genpd_sync_state);

For now, I suggest we keep using of_genpd_sync_state() as it's already
exported and does the job. We can discuss if we want to change that
later on.

[...]

Kind regards
Uffe
