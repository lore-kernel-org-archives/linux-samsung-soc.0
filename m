Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798558178;
	b=5mQPcInegs6Dl3wyr5VfIsB7J1lRiCOnPJYoalULY2pbOu0hKSF2Pwjbu91koYiSps5X
	 up2AjBDy6QW8X9yTMN8n0hVHOvuUC4RKCs5wFdR0IN9UUFHoTVhRn0YXZXVVxd6xL3RSH
	 8Bw+cc/qRUC3rbEaWtWj4k5C26Q8lx/IFwjUtwvtZasZeXdehQ2tnzRUBuOw2I/ltnZ8j
	 C38yaGZ3l+ASnIa26cAdiqSOk4YcPOezJy6aSEWjse2+Giay8MWUwlPhD9A/MNdgbGbgr
	 FVec1uRShhvmuYWOdLnvasMpvgZnRpBxjDrxRjBMVWXpC1HiYIzrYmFn53dPEZF+ugg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558178;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
	b=XeD6kq/QSPIlX6CZwMII2aH1G8WuIdjZJWc+qRCjT9kk7lHFDYMqvP4EvMVIfGB4KRaf
	 ayCkoAMuEQEaVW9nD5C4SoupiPRHxqgLiEf8TFkwDEaosbqPu/fyeg6CHl27X8iT4sIGz
	 lMXumiy47CDItDr4Cl/Lr6GS0lHl6sO7cZPICZ8pUe0HWTcGrhH9+Xm2HB+WORPe/m9dU
	 TqP2FljJhm0YZWcAR94U3Q+8MCFREeC3mmnn9I1/RsbJ3Y3KNw+LHVeJBISk6mJTq29lz
	 1uh1Tm9LaSOk3wEfZ4swlq/FbIrXptkVf8Uipm/0dEIXJOcFVCHOHvFY+srT8Wdwm2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i5kAFxWw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lym5beNV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1DDD606A683
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 15:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1DDD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i5kAFxWw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lym5beNV
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkRSj2697264
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 15:29:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=; b=i5kAFxWwWakL5r2T
	FLRj92ggShA4YdvsFA+BhIjnTkDJTkmTMlv7EIGO5R0K0pMTj2ObDUg6horztBLM
	1sDfVfavEQ3rvx+uLp1DQeJVtqSvdSc33hY3wV8Fr9oAWgglU679lcEDYRlsUI+i
	PHPu8Kf9tVRVxbwb//dv/dY6Dx94pF+fiM/Ffa39LJF78A4QGVnHfjlrXYljZ1T/
	CnJIHIQAc2UDk/KgXliuwZFET2fFVCPKye4+BEUS6GKYQGi10/xJn2jKWSm2x6zz
	yhi5N+hmQ7nBZt1F4LppT6MU71Sk/gCG+/flMok8RU3x4KZWD1XlByLmID9+sJHn
	fSzQnQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw3sba07-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 15:29:35 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce131c6d29dso6441299a12.1
        for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 07:29:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558175; cv=none;
        d=google.com; s=arc-20260327;
        b=srL1ctKPMHTPneBeSZFF5kyIfCCS+2dyNuu3THToFJcHZn05slBSjvv9Jk7/YuZmE8
         qkhm5kJGhPEUwWwKnP6P8qn1TVmLdiPfJkYZjMfaJRcpMhbZXtSSJFyFaJgbGrPAAHVn
         zp0IsaPU/4yD4uhw97778ini+W7sNFlIbTIE14XEjqUl2q9+vPzvQyJysZxYtt40SjKs
         UadqMJHVIbILh/QpSkilhM8pji81WodW7SFNoOjjudwP6u7YyWg+6z5RPOBpoEzAqeSX
         7Dy4FNlv88OrSMakiWqk5NxohHpRTlh0cyLiV8RPjwarEiflF+faj9l9bUFZP/6VAurl
         iEuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
        fh=6JSMjVaFwD10xlUrj8GBkM6Wv83Z8mJdZHnewyNsK3Y=;
        b=i07DTLsZwNYo6fEzcfjeJ24nR9CXRQmAbcSf4p+9099ethx+SLOjWcaEBkD6ulARtS
         ScGPKVaK+qGdw19KnF2lu5rdYdEOGR+niSitXWzMTsKx7SGq2bFjci4CppOHR1u6YLHp
         mHm/p5RTIJ48S2Q3j11x4acYzMmag62m7O1A9V4qHWaoKlrbDTcOjrSy/6bYUOMhrL2U
         mYA+u44D9sTxGZ2yrMfwDpavUUcpVLD4SM0UfHth3dGk1eiYU6+ubaWgA/Y/1WLYdrb2
         RRXOWev1v55AIh0cab73D+zmjx2k1G+R7EMPlHpkUpRUR/hCww/OMR52NaZP0CB2oDda
         82ZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798558175; x=1799162975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
        b=Lym5beNVWcfxyoiILqfSvL48mF57VNmeytMXK4azqiosTd3QcR3niGX32t2XWNnxJD
         KvrvHruDZTL9pjhevw9VBGUUbVHZH0HfZsxWk4GWoOpzwSq2QHmYfKaxNa0AW+doGc0h
         y7C27XRlf1yjk6ioaDGkXnhkj6aruyHfAif+i4ScIwXvc1FnqVLvzfj/LXeyc9ZAqW14
         KpcAFgzyFnGD2aKY9/zQ8RxuLg8XWr+ZpL1SrWmtePbkFv0zy+hNViz3eiVe+HhRPaG0
         TFib9cmxc5lfAQ0kVFqczly0cmCbaF6ietWuBw/X8nV+0n5qpxSAayHKrGXW9C1m9BQY
         3ung==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558175; x=1799162975;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
        b=RbaJuojEdjKFT8O+daO4RKSr1qCHuqLwscJRWlp0eTOYcc1oyUcLShKeRDVBYr/KBq
         lY9YRE4516oU12HTrZTYYnhZ19VA3VC0F1n3lx/8OYFvgjPk3T+MhFS/jYoXxKV/YqM7
         hcgCi7flqcGNO/H4FjKXIoEpxhKmBX6kKYm7pxkRkH0vcd99OjoGAWyhh9N99P63X1Lv
         B75cN+pwJq2dy5j1i3YY/GspUqTjg/5LgkSiz8Vdz2NYyYuIqoxjRs1uClVO8CzYfVp9
         O7srZMHEqJCFu5XwOCztRMS77HDRNCADFFktFuEkPgTmNQ3qlGyPaffinyLTk3CH8anR
         eDvA==
X-Forwarded-Encrypted: i=1; AL+hErHpJAclnezRCx+0A+E777z/zeVZ4g2H9AMKnpzZLarZ1ZFOfJf6qeopKIvUlBbx2x2XsZu2nkddwen68ZeN7sNrzg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH7t/GUt3w8xdfI6Ei61+YLPbklBhGPdhCd8tfNnQexotEsQBnc
	B5afZVeSL3q1SjhTW3EOUAxy0nOmOqNs90a+CFqAzxroJ6DfaPrLga95XOtEORiWFpKFGAKMlQQ
	RitgSHNFY3BiOhdk/5HFQK8cIFf4sD4cIQHIlT44nglYcEztJa4NHhH7WQ1jNHLuv3GfI7Hhwtr
	OANuoQwuPxukJyQyjXp/7bN9qoixy5Ls9r5sMoG7RLLXsI7sZ5
X-Gm-Gg: AZFdTZcbjijjhO6wN2x5m5tOaOhFyesXJ6Cr8yIXPxn7c5ni0RqrmGizbRij3lzOIqs
	fOjfNCt6SACdpkdx7z4rIIaoABvLXVrQncNjr02eUtD7s1+z8ZYx1CtOs7OkzYCdW4sHy6div/r
	187eK0teXt31CaZVe1CxrRZwA7rYS2X7bQcHIzkr17NIXIUGm+EKEAa0Qzi5JdmDtWYC9v
X-Received: by 2002:a05:6a21:328e:b0:424:f464:c4c3 with SMTP id adf61e73a8af0-430df6cf309mr19722726637.30.1798558175189;
        Tue, 29 Dec 2026 07:29:35 -0800 (PST)
X-Received: by 2002:a05:6a21:328e:b0:424:f464:c4c3 with SMTP id
 adf61e73a8af0-430df6cf309mr19722670637.30.1798558174678; Tue, 29 Dec 2026
 07:29:34 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:29:23 +0100
X-Gm-Features: Aa3M54rDe0m87dVc94wfgWbEWjC7qqonyp9euip9gXRghSXD63xzU3n-oC6AU7A
Message-ID: <CAPx+jO_F2QmryCDdxO=yvgjgt8TdODFD+ABJBnmDT-57i0r=+Q@mail.gmail.com>
Subject: Re: [PATCH v4 4/9] driver: core: add dev_shared_sync_state()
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfX28KiqKQ3R1Mm
 oNQK7KfLSuWzBxDjCROZXxp8kGGjH5Gyjcat5ijwUMnEejZ/CpjhO5FO+hwy+uN7sGPKDy//4B+
 fid9mQ8JuDIXbztp25p8ewErM7xAYU4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfX0E6yZmgk6oLX
 xgQ2KQlabG/NRuz+VWuGUo1MgMhIBoU0PXhCU6CiaLcVgHXE0cY/u3sGJz4bU/PyPuHi7mit2TU
 aalPnQ7pqMVcCYZF8FQIYnhbBnvRVjGz2Y/Qpt/qtPi3VvbcFuFJ42X/0FtmFsiEmKZFeVevBl0
 2OrDb4mQMNFvYJjpMmDibhZPWNgXkC5PH82MoIN06pWBSbfeEVER0JynfuPOaVRSgJ2NwRePgFP
 Nn0DmvgTfVzSaU3D3Ik3dnHpkg4AJJGxbzkZOMj/0qRlK+rKtf4/RglWCtiI9fxrDrOPsodaPTO
 sHGzeShzAab6RT3pdKEsRTy4JFWIPM8yb6jp6Wx8I5WMA+WDuAs2u9XxnthlyIN5LXkznGR/b3s
 BwUJMHPz/vnSVClbkipPcrKNUoEsW9LqgMq0mN+t3HYwi6WYiQZbA287VMUHmxKZqwSm9La6I7h
 hL75tuLUUSNfnUCpD4Q==
X-Authority-Analysis: v=2.4 cv=NLVAaE6g c=1 sm=1 tr=0 ts=6b33d1e0 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=OGjWj8McAAAA:8 a=20KFwNOVAAAA:8
 a=4TLvZH70k8p4G6NDsnAA:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
 a=UYjydHh6ynBBc6_pBLvz:22
X-Proofpoint-GUID: Qzc8j3Z4LTEtswuWDrvJI1rnCr6s4PmS
X-Proofpoint-ORIG-GUID: Qzc8j3Z4LTEtswuWDrvJI1rnCr6s4PmS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290061

On Mon, Dec 7, 2026 at 2:50=E2=80=AFAM Brian Masney <bmasney@redhat.com> wr=
ote:
>
> A single device node can be a provider for several kinds of resources at
> once (clocks, interconnects, power domains, ...), but the driver core
> only allows a single sync_state callback per device. At the 2026 Linux
> Plumbers Conference in Prague, the discussion settled on rather than
> having each framework install its own (mutually exclusive) callback,
> the clk, icc and genpd subsystems all install this one shared callback.
> Because they install the same function pointer, there is no collision,
> and every relevant framework gets a chance to run its sync_state
> handling once all consumers of dev have probed.
>
> Link: https://lpc.events/event/20/contributions/2504/
> Signed-off-by: Brian Masney <bmasney@redhat.com>
> ---
>  drivers/base/core.c    | 30 ++++++++++++++++++++++++++++++
>  include/linux/device.h |  2 ++
>  2 files changed, 32 insertions(+)
>
> diff --git a/drivers/base/core.c b/drivers/base/core.c
> index cbe05197d4a0..3d35becbc076 100644
> --- a/drivers/base/core.c
> +++ b/drivers/base/core.c
> @@ -11,12 +11,14 @@
>  #include <linux/acpi.h>
>  #include <linux/blkdev.h>
>  #include <linux/cleanup.h>
> +#include <linux/clk.h>
>  #include <linux/cpufreq.h>
>  #include <linux/device.h>
>  #include <linux/dma-map-ops.h> /* for dma_default_coherent */
>  #include <linux/err.h>
>  #include <linux/fwnode.h>
>  #include <linux/init.h>
> +#include <linux/interconnect-provider.h>
>  #include <linux/kdev_t.h>
>  #include <linux/kstrtox.h>
>  #include <linux/module.h>
> @@ -25,6 +27,7 @@
>  #include <linux/notifier.h>
>  #include <linux/of.h>
>  #include <linux/of_device.h>
> +#include <linux/pm_domain.h>
>  #include <linux/pm_runtime.h>
>  #include <linux/sched/mm.h>
>  #include <linux/sched/signal.h>
> @@ -3251,6 +3254,33 @@ void device_initialize(struct device *dev)
>  }
>  EXPORT_SYMBOL_GPL(device_initialize);
>
> +/**
> + * dev_shared_sync_state - shared sync_state callback for multi-resource=
 devices
> + * @dev: device whose consumers have all probed
> + *
> + * A single device node can be a provider for several kinds of resources=
 at
> + * once (clocks, interconnects, power domains, ...), but the driver core=
 only
> + * allows a single sync_state callback per device.  Rather than have eac=
h
> + * framework install its own (mutually exclusive) callback, the clk, icc=
 and
> + * genpd subsystems all install this one shared callback via
> + * dev_set_drv_sync_state().  Because they install the same function poi=
nter,
> + * there is no collision, and every relevant framework gets a chance to =
run its
> + * sync_state handling once all consumers of @dev have probed.
> + */
> +void dev_shared_sync_state(struct device *dev)
> +{
> +#if IS_ENABLED(CONFIG_COMMON_CLK)
> +       clk_sync_state(dev);
> +#endif
> +#if IS_ENABLED(CONFIG_INTERCONNECT)
> +       icc_sync_state(dev);
> +#endif
> +#if IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)

This should not be needed. We have stubs and
CONFIG_PM_GENERIC_DOMAINS* are not tristate.

> +       genpd_sync_state(dev);
> +#endif
> +}
> +EXPORT_SYMBOL_GPL(dev_shared_sync_state);
> +
>  struct kobject *virtual_device_parent(void)
>  {
>         static struct kobject *virtual_dir =3D NULL;
> diff --git a/include/linux/device.h b/include/linux/device.h
> index 429e39f647cf..6303c99763ba 100644
> --- a/include/linux/device.h
> +++ b/include/linux/device.h
> @@ -1145,6 +1145,8 @@ static inline int dev_set_drv_sync_state(struct dev=
ice *dev,
>         return 0;
>  }
>
> +void dev_shared_sync_state(struct device *dev);
> +
>  static inline void dev_set_removable(struct device *dev,
>                                      enum device_removable removable)
>  {
>
> --
> 2.56.1
>

Kind regards
Uffe
