Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239282;
	b=ugeQ5YqXQlGX/IRf4sLd63tiG05fIEjPihUs9U5mggV/OeSi1bi4a/TX2q+B8DJvfZHk
	 Am39eq4unmLhckogS7hOdVEIpJPJd2IeMMC44Jjat7owh7YKhfcUiL4fWk03S7no49j8A
	 QmVV71M8mrD42kDUDLavST7Q5j3T0rU2NjHZ3D1u1ofLSJ3sb97tt8Z0QRH9/cXdnqZM7
	 +5rnzraN1VasXTrAUWKKaysZsJWyPS3FR8z6L++fQJEgnrzaZq+tZcK2yO4rr/vibOYhA
	 GwBlZSLkjQvf2hvKkMevPd1DxN5JF+h0m0Wyn0b+K6yCEdbVhsb5ggQCgEAujIe2g+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239282;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=88wN70Iljdk11qgMYmtN6u9bw9HEyFmAa2V0Nti6VOE=;
	b=i22GHpKip98AeXLE6/AyF1uxTRddmqwSR6GT3DECmEQMEsuz4+JxJPJyzm8+AU1HAbmM
	 1YSK+JRRrl8T/GAeJ4tbUqxc0bDtAtq44+ImaPQHzBS6Sh+dXS/gt7mkGU71l31GrjxoH
	 lgvtrLPTDp22wfDG/QmL5XiL8yCTxoxTcp1g3K5hXH8yLIZZojB7+5bwvMgDMNVQh/3mA
	 wb6WGcL4sXHi3x5gCQCHQJOPQFmBlRxeQBLbConS+teuBvQRDxFvTVGNEBQgyOrF1kpau
	 IMPM50AVDnqxhCu9Ra4uAVraH10qSpBBDpLjbC0BOFA9ltnWeZl+VDQgwq07dZcTpcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjHpC2oo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA46560718BA;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjHpC2oo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFB0C1F02830;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239282;
	bh=88wN70Iljdk11qgMYmtN6u9bw9HEyFmAa2V0Nti6VOE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JjHpC2ooCxf+6CuxClQuD/NXDMXYU2z/leRzdU08cYWkQblmJ78wCrPvwaXaDViJ/
	 VIpBoN2AtcYp+iJj57FxAZ1htzLSo8aLxTKH1orsyQmXaLJy2/s31KzyJVcWS5DKWe
	 FmgJqkXtie2IJGEThEtYX+7mz7Wkwshl72xQJTk/Z8JvbAQk6lEhDY9FM/Pk1Kk9d+
	 WNdwoDalBKNKN4ItfRMfr1AVR7WAfZKWaEpZ0rbv2aEGEGPFnP45/FsWO5Ca3skG3y
	 dlnG4Hjz1bTHXIxwtFfcpn4+twae72iA79f+9t1eNkm6285QZ4pL6rOY7f6NUIAlzJ
	 3RDgO3nHYOtHw==
Date: Mon, 14 Dec 2026 10:07:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: linux-media@vger.kernel.org, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Peter Griffin <peter.griffin@linaro.org>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH] media: exynos-gsc: disable the IRQ before releasing
 m2m_dev
Message-ID: <20261214-polite-festive-turaco-c3147a@quoll>
References: <20261212092627.2751926-1-haojiang@stu.pku.edu.cn>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212092627.2751926-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:26:27 +0800, Hao Jiang wrote:
> gsc_remove() releases the m2m device before the IRQ handler is gone.  Its
> first statement is gsc_unregister_m2m_device(), which ends in
> v4l2_m2m_release() freeing the struct v4l2_m2m_dev allocated by
> v4l2_m2m_init() in gsc_probe().  The handler registered there with
> devm_request_irq() is only released after gsc_remove() returns, when the
> driver core runs devres_release_all().  An interrupt arriving in that window
> runs gsc_irq_handler(); with ST_M2M_PEND set by gsc_m2m_device_run() it calls
> v4l2_m2m_get_curr_priv(), which takes m2m_dev->job_spinlock on the freed
> object.  The window is reachable while a stream is running and the device is
> unbound or the module is removed.
> 
> A KASAN report for this path is included below; the freed object is the
> v4l2_m2m_dev and the freeing stack is gsc_unregister_m2m_device() <-
> gsc_remove().
> 
> Stop the handler at the top of gsc_remove(): disable the IRQ before
> gsc_unregister_m2m_device().  The driver keeps using devm_request_irq(), so
> the action is still released by devres_release_all() after gsc_remove()
> returns.  disable_irq() keeps gsc_irq_handler() from being invoked in the
> meantime and, when it actually disables the line, waits for a handler that
> is already running (it calls synchronize_irq() internally), so no separate
> synchronize_irq() call is needed.  The m2m device can then no longer be used
> by the handler after v4l2_m2m_release() frees it, and no explicit free_irq()
> is needed.  The rest of the teardown order is unchanged.
> 
> Fixes: 5d71833804a1 ("[media] gscaler: Add m2m functionality for the G-Scaler driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
> CONFIG_DEBUG_LOCK_ALLOC=y).  The unpatched kernel reports the use-after-free
> on every run (3/3); with this version applied the same test produces no
> report (1/1), while the removal window was still widened with a kretprobe
> and a fake interrupt was still injected into it; the IRQ is disabled, so
> gsc_irq_handler() does not run.
> 
> A reproducer is available privately on request.
> 
> [   11.298277] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
> [   11.298298] Read of size 1 at addr ffff88800bf04a30 by task sh/106
> [   11.298322] CPU: 0 UID: 0 PID: 106 Comm: sh Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
> [   11.298354] Call Trace:
> [   11.298360]  <IRQ>
> [   11.298587]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
> [   11.298630]  gsc_irq_handler+0x108/0x1d0 [exynos_gsc]
> [   11.298656]  ? __pfx_gsc_irq_handler+0x10/0x10 [exynos_gsc]
> [   11.298681]  __handle_irq_event_percpu+0x110/0x430
> [   11.298702]  handle_irq_event+0x54/0xc0
> [   11.299619] Allocated by task 83:
> [   11.299670]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
> [   11.299708]  gsc_register_m2m_device+0x149/0x220 [exynos_gsc]
> [   11.299734]  gsc_probe+0x45d/0x500 [exynos_gsc]
> [   11.299996] Freed by task 106:
> [   11.300044]  kfree+0x31f/0x500
> [   11.300054]  gsc_unregister_m2m_device+0x25/0x40 [exynos_gsc]
> [   11.300079]  gsc_remove+0x30/0xd0 [exynos_gsc]
> [   11.300189] The buggy address is located 560 bytes inside of
> [   11.300189]  freed 1024-byte region [ffff88800bf04800, ffff88800bf04c00)
> 
>  .../media/platform/samsung/exynos-gsc/gsc-core.c   |    5 +++++
>  1 file changed, 5 insertions(+)

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




