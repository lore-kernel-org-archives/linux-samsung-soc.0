Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732991;
	b=XN91y2ht8UDV+ldwXdP2I3Gcev4Fj/3ouBedX7Lwj43JCMeR4G5DzKvfZ7k+fRLTN9Qb
	 rvCQAAoK6OiYbo2drI4qhToiJ0knIfVXpAsIlg8qB+3dSfkWwpIjVJ/Urto97ilPdqB4h
	 bm5XtKnxdxYX1qPtwvhnF5GrbHi8yFg/qQZGMmd98JPWgDj1IZe7D343GMNN9cjLltMHN
	 dRSLYJnmr256PQyhqfLOeclDvR7F11t13ltsLkuu0O5ZfrH5j0sGSKx2XEVQlpeRHbDc/
	 63oIU34VMosbXR92IjE26JVX1Zws1QNF8j02wlXkGKdg0VVN8Jy6UOKvk3vFyp36shw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732991;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sveh33jyx7FKcAnHk0UH0apdggQ9oZLvCyOPRr259OE=;
	b=nN7CRNj3fzx4RQAtryMEju7pUxMhKLdWsVo4ycBg8YazLXZ1RppThj+H8Rt98NfEEs9U
	 ic8su6g2jxt6YaH4Uj/dWIMkHOEOWXVNVffrCc7cm10Bg+WSVHIedQgZMOipolyUPJIQ7
	 dE7GlkCP5m+63gjD3ncJql+C41D9FIyGx+/0RsAVCxNLB2DUe16JoMap9ENxQ8DuXZCz3
	 fikvS5PboMfNuIju24LS1MJL6pSfTCBFXa2xGzyA5gRhKUizvrRQFyhpKQiAA+kcXkljH
	 2c8MkyDFtIkrfEzpdeNP8AenlE2k4QYHMTaSFb9W+mB8BY6QZ4tW0SJZmMsnMOALJAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bqwn1Qpx;
	arc=none smtp.remote-ip=91.218.175.50
Received: from out-50.mta0.migadu.com (out-50.mta0.migadu.com [91.218.175.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3334606A685
	for <linux-samsung-soc@vger.kernel.org>; Thu, 31 Dec 2026 16:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3334606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bqwn1Qpx
X-Envelope-To: linux-samsung-soc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ulm/L6zAIXH2a1LD5Oeg3kbUZ+6nE9e3xXeMqGX4R1s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798732989; v=1; x=1799337789;
 b=bqwn1QpxW48zf07VcwRt1mifFoyIcq76AaNoT9SbjQT2TX9nMr7YejqmztQGJaGektXmSbPM
 7G9ZSkeGKI2fxijyHXvktgBQHxPN8elnvmPYuE0d1fuDRIjBypv8SquiiasvRkl6S41P1ExAl4L
 LL347x1CsI0WXsKCuXwdg0vg=
X-Envelope-To: linux-samsung-soc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5fe2c9315ce892f9;
	Thu, 31 Dec 2026 16:03:08 +0000
X-Mizu-Trace-ID: 5fe2c9315ce892f9
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: Luka Gejak <luka.gejak@linux.dev>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	brgl@kernel.org,
	krzk@kernel.org,
	s.nawrocki@samsung.com,
	cw00.choi@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	linux-pm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] power: sequencing: Add support for the Exynos Modems 5300 and 5400
Date: Thu, 31 Dec 2026 17:03:07 +0100
Message-ID: <20261231160307.127415-1-luka.gejak@linux.dev>
In-Reply-To: <sashiko-outbox-293496@kernel.org>
References: <20261231021553.365721-1-trijalsaha2012@gmail.com> <20261231021553.365721-4-trijalsaha2012@gmail.com> <sashiko-outbox-293496@kernel.org>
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

On December 31, 2026 2:28:14 AM GMT+00:00, <sashiko-bot@kernel.org> wrote:

[ ... ]

> Does struct pwrseq_s5300_ctx need a mutex to serialize the pwrseq, reset,
> and shutdown paths?

The locks are separate, but I don't see how the reset in the example
can run during normal shutdown. The WWAN driver is in a separate
series, so the ordering isn't obvious here. During crash recovery it
issues both resets from boot_work. Its shutdown callback runs before
the PMU's and starts by disabling that work.

	disable_delayed_work_sync(&sm->boot_work);

So by the time we start writing to the clock buffer, any reset from
that work has finished and the work can't be queued again.

[ ... ]

> Should pwrseq_s5300_power_off() also clear ctx->dump_gpio to 0?

After a dump we power cycle the modem and clear AP2CP_DUMP_NOTI
before turning it back on. You're right that we leave it high while
we wait for the modem and PMIC to turn off. Those two sleeps add up
to 80 ms.

I'd like to check how long the bootloader needs the signal. If we
can clear it as soon as we assert reset, we can move that write into
pwrseq_s5300_power_off() before we drop CP_PWR_ON.

[ ... ]

> Can pwrseq_s5300_reset() run either reset sequence while the modem is
> unpowered?

The boards we have all keep VSYS on, but the modem itself can be off
when we request a power cycle. If an earlier attempt left it off, we
need to be able to try again, so checking ctx->powered before the
switch would break recovery.

For a dump the WWAN driver only requests the warm reset once it has
a reference to the link and has read the firmware table. I don't see
a path there that normally asks for a dump with the modem off.

[ ... ]

> Does returning early when !ctx->powered leave the battery-powered clock
> buffer out of low-power mode at shutdown?

Yes, we can skip the writes that put the S5910 into low power mode.
Disabling the PCIe target clears ctx->powered, but the S5910 still
runs off the battery. If the modem stays off until shutdown we return
here without doing those writes.

I think we should track separately whether the S5910 still needs
those writes. If we can still reach it over SPMI with CP_PWR_ON low,
we can keep the one second delay in the shutdown path and avoid
adding it to every power cycle.

Best regards,
Luka Gejak
