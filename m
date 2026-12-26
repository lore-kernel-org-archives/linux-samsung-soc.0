Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798315059;
	b=wd9iY2z45/57iJKis9QZkMVUO9/AszAZo8vy0pHPtvTUWZOVRyn92UFY/Nf2wBKXbH+l
	 pBgKTdEnTV8oT92GRvI6nd3ajqj3jfKODM80ipspl+INZpqaYWeSirNbNoVSS9gTp19Zb
	 C+5kS96z9CqJrbU1wpGEj1uw5ClIXeA1+KuJfXsdt3ykOQMyZnMk3ZP1RolRDIGdB/duy
	 1mM7/54V8CKpCbDG1DqI/vOwwltzW8ct4kXNnJpZg5L9yEzqG5LA4hu6l/vlVb36Y5W+/
	 8KKPQex3H+IU7HaeKERfWBEok4tKc7hiIcdiMnMYzH0C45fJlSAbFmtJYY4TZD3WF9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798315059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZwlfIYFVdzhjhAPUp2HUU7QkuUX+izWG1FaVdNy/0sQ=;
	b=RPk8nXPzU5PQ2wtaAyi5IdKkA8fgyTA6feDq5kEwFjS6kIFXssPcw9bO26wkvKj08PvS
	 NtgFjKqMropVnLmrk3xDvoI0ZZqWWIM5Y8oe1qKH/AvoFi4MRuNVyKC5BDRG53UZaFUEt
	 ID4qkMnof++uB0sbHGrBCefW6YcyCfiEUR7AeywdmfhaIyuwf7Uypi1aBVwLOPGfEsyxQ
	 SMjCuoOR2816QRxgooMUdTnytQ+zpdkpI7IbiNckIVdCqygn3W82DESgAhGtjTmW/DBzA
	 cbpAF/IJnKgwOwxli7PEKSd4SSU4/KBobNzExhWqAn8sJrAkkuiQw71QbbaQKFCCz+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qu4xNEA1;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27AAE606A31F
	for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 19:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27AAE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qu4xNEA1
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55ca0025c1so665482466b.0
        for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 11:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798315057; x=1798919857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZwlfIYFVdzhjhAPUp2HUU7QkuUX+izWG1FaVdNy/0sQ=;
        b=Qu4xNEA16+NiBzFLkNMnltwGJggCdczgIlaN4ehYAhKDShEB0c8ZXFdd16LZtPOHPp
         PiyRD+rJ5qsVw3xzm8UTFfUrBh8KRenFfO9Ks/bOi4WYluXcY8cL7f1BrwYXWYWcf198
         MyBX8AhTgKSkMyD7JEorDoHR7qQAeR5KFw8IXajeicDZZjOu0KXy0axDTvRshHRzm5Oi
         u2YbmLisUI0hIQX9FmsmrNjcOfmxuQi6lQ4qG2ujF2gyPM+wuFWObFdt5VlpHHlX/sHA
         lYl99flR5rNW2UzeIM2N5Xb8JcXGjS4X0Rm5lM7EnE/eQczT8GoHAUuuiN1kHCLFyuc8
         unbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798315057; x=1798919857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZwlfIYFVdzhjhAPUp2HUU7QkuUX+izWG1FaVdNy/0sQ=;
        b=RQ+ebjN5HeEx6j3Ooq5qTCD4Nsu47G/O0FXM8qnkP+GUF2nhQK/GVqqrxpjBDTUVN9
         ihgC1lhYykXHnROpO7M9Vok++vYg6VzlI80rZA+FB/Mu4hKHDzLja5pvc/hKsUYupQV8
         ys6ywKolwcHZE9n+VQonkNfO/02hZKusEnhMEcvVN//VhckUxl7stfDREhaCY5h9dkut
         BcQ3CwiCt6RErgIj/1WYx0sGjtuq1R6H1QpH8t237rf1mGEp5PWgpUd5IiMZ7WdOq/TU
         7mWht4EejW/p7q9o4XoG+oLyHY9rIjBov86iOBg3IfLKd1qYLwJ3+Ym8FAy+VJGAkgYg
         dqzg==
X-Forwarded-Encrypted: i=1; AL+hErEw4KNa+yhkuF5cJ47CkQ6G6oIAM9JgYShC9GpZkPdE9+hUCcUk8pUVI+MCsseARAq0MRcvyWEdjrOJsKUEx4k+EQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF/63rVc7AQUl+DeslH0kT8D+6szMRk0Ry+19HgVFzN5CtT+8vJ
	rAcYRWTUR1J8mlVtsO/dp6oBXuQDnLQHHsZd22F9DutgqCw3n29QcaPa
X-Gm-Gg: AZFdTZd4ngEHdj21STOh2hk5t/vXCPPOQpU/56z3Ketk5bgcMjoPC9HwseqbLtKCOeC
	mxc/roPQ1oLSlxYmxdNLoOjmSfHxQb0uysQ/Q2P9hk4kervYb99+oiX33VNCUeAjcrcxcfggWf/
	qGATsL/Ws6E2yQxCAHolMdCD1MBIuTojYidOZigPmhn7kbEyZp3By33yS+lN7UoZG6+/qN92iad
	Qm2lW+6h8JGMbZwx6dWkD7BuMN0VaHTTP6f4cocAFa0bKNmObcyNegNoTRZldNVVmc237c3Ewy9
	Zb4/yM6xA9scMN/0QL1/0STrzC+16Anrxft7UubYtEl/yJ4EpsdxOwbcxzmS0/rnatWwT1DXv9n
	EkzHtEaolRPUS7SfR19JHUZpdsooe+2DVWN1AXQmxg/4L12nrSGLEk32+x6nBiAI2KoI9ug63gb
	FoBbaih360ujcdwf14r+eTBwOy5SqFG7r0UQm0IllFGTErcpaySwUFYFLEXGT7Fb+DGDyKqjzcf
	JB36voPUoaEm+DAPyroNW94lIirQg4Dq8b9DDlg1lLPtOEXcWq2t71e6C18N4qE+wiI4Prqpea0
	QW9lzDwblAs4+rdmkovGTOY+Y1N6FVXyOVocWjkFsIUelbJhkjPm7AWKW0cQaasLa9Zqb+ThBQP
	M2tEIAdm5lX+fhw==
X-Received: by 2002:a17:907:9605:b0:c52:701c:eab3 with SMTP id a640c23a62f3a-c59ea82da53mr849390966b.43.1798315057211;
        Sat, 26 Dec 2026 11:57:37 -0800 (PST)
Received: from localhost.localdomain ([195.155.170.199])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e2fsm627920866b.5.2026.12.26.11.57.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:57:35 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	Sam Protsenko <joe.skb7@gmail.com>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] clk: samsung: exynos850: keep APM RTC PCLK always on
Date: Sat, 26 Dec 2026 22:57:31 +0300
Message-ID: <20261226195731.2164182-2-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ed714090-fec9-48f2-9e17-545ffd33d962@kernel.org>
References: <20261224-clk-exynos850-rtc-pclk-v3-1-3100b968f26c@gmail.com> <ed714090-fec9-48f2-9e17-545ffd33d962@kernel.org>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 25/12/2026 08:39, Krzysztof Kozlowski wrote:
> So maybe clock should be taken by APM/ACPM device? Does the firmware
> operate/needs the clock regardless of kernel driver?

Yes -- the firmware needs it regardless of any kernel driver. The APM is
a separate always-on microcontroller; it reads RTC CURTICCNT over APB
from its own power-sequencing handler, which runs on coprocessor
(WLBT/GNSS/CP/CHUB) power-up independently of the AP -- before any Linux
driver has probed, and while the AP is suspended. The consumer is not a
Linux device.

There is already a Linux node wired to this exact gate: the RTC
(rtc@11a30000, clocks = <&cmu_apm CLK_GOUT_RTC_PCLK>). But it is
status = "disabled" in exynos850.dtsi, so in a default config nothing
claims the clock and clk_disable_unused() turns it off -- at which point
the firmware's APB read stalls and the SoC warm-resets. Leaning on a
board happening to enable the RTC to keep a firmware-critical gate alive
is fragile: the firmware needs it whether or not Linux uses the RTC.

Modelling it on the ACPM driver instead does not really fit either. The
Linux ACPM support (drivers/firmware/samsung/exynos-acpm.c and its pmic/
tmu/dvfs clients) is the message transport to the firmware; it does not
own CMU_APM gates, and tying this gate to its probe would reintroduce
the same probe-order and AP-suspend gaps -- the firmware's RTC read is
internal to the APM and is not driven by any ACPM message from Linux.

So this is the case CLK_IS_CRITICAL is meant for: an essential clock
with no manageable Linux consumer. It is also how the two neighbouring
APM gates in the same table are already handled -- gout_i3c_pclk and
gout_pmu_alive_pclk are both CLK_IS_CRITICAL for the same
firmware-owns-it reason. This patch just brings gout_rtc_pclk in line
with them.

Thanks,
Adil
