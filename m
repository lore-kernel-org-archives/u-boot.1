Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9156606A333
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xfVbHhyb;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DPVzUfyy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 936E740EDB;
	Fri,  4 Dec 2026 18:14:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1nYCCykD6iaU; Fri,  4 Dec 2026 18:14:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C356C40DE9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796408042;
	b=NFtlrzjjBbKs0knkOgsxiWJg9nvNrFo86YN2zDIBxEZsiUKPCNjuRj12YgYWI8TzFjj1
	 sLRnDAylnS+V+ixubVh3IOLobCH0INUgfUy+YdQ8w9EnG6FZpNd/0vty6v1l9ziB+xVDT
	 7Uy74PQl7GLyyyrMjujG2/1CU6U31WrqV2uXIT+6SCBRX+dQWxmxOLW+hbPDYk5f/5UvC
	 Hy29b8BRWujFV9DpVGK5Y2W7Kr+fAYcH/FubHvPtG6xPDYk6/dTQoZux1w7bQUE7BvRqD
	 Gqa2LRqbCk1GQUxKpZh1t+CsBwkl8pyM9kOGEn7r5GxtvmpljU2wD88LhT+qGreuGFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796408042;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=QZQbWc5h/Cabro/Xmh2sbC73YjU8cRIUwlm92Foat3o=;
	b=ni4Hn4HWK1b70SJn2KDxui95w0c4wxjJYS6O6JpAJUH9V5rC2Z8gkTq1uNiqZIjY8+4W
	 bvnxj28+7A1X5xyElNO2lhELCVIAvKlufKYEZ/GcHxuZyyZyzCFzIdC5u5PoD/88Z+UUc
	 eEgQXgvZfTwgSNCNXKvNMdMAdn5hvk0CPEg97mHObykpzAHmJgaxKOP0lECcQvajibXqf
	 hfFlPx68T+0IbQlH4c2biiWe3uJQaYun87nSlBFG8ViB71cF4FKG/hO/mxBOLhsSQvThC
	 jEdIJl/w2pe+1SCoG+E+Plx2JCA342eTCGcd7hvZ7QDHSkmU/AIDvMbbdVEUTAYk8cg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DPVzUfyy;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796408042;
	bh=QZQbWc5h/Cabro/Xmh2sbC73YjU8cRIUwlm92Foat3o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xfVbHhybDIGl42NgeQtXVxsDUwYPjSYVboYBHY+GcnHR+E1Xjme7m9SwpCKw0QJKY
	 sU0gd5+PkScZB84DX30dOfK2pDeivS5qAGP5HlUb/3ICMyjFH/OqJTGXgmC7NT49tX
	 Be365hAGbMRv6/MCem+Rnbm7pozku/mv0oA0EdOfQfNgos+H98C7LLZX/j6t4oujbS
	 Dik3tEMQHwPWRwpSm4Syf8j2L95GjdY41lrdSKZfAZq6MPX2nambGMxVok14wX5Vc8
	 k5k9HGuAieWKlURRsWjdQVIw+9dGUZjFz7XXTq1pzOUGXxHdtnZqsLamM958jtD7f4
	 WBvI6wHAPGpDg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C356C40DE9;
	Fri,  4 Dec 2026 18:14:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 773562E0
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:13:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5975940D03
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:13:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QOWub0Zw-n_V for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 18:13:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3A3D740E1E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=andrew.goodbody@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=DPVzUfyy
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3A3D740E1E
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:13:53 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so17841415e9.1
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 10:13:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796408031; x=1797012831;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QZQbWc5h/Cabro/Xmh2sbC73YjU8cRIUwlm92Foat3o=;
 b=DPVzUfyyK61rIm1wqDJIRbPytuvkLBcMU13WgPhQyl5Nqred1C7giJ96hqxar8xGw0
 Pc/A6JLSYmNVYsb39QZCKlAB1hbrbPh9DeLcBKDXeNjxqZ4BjRl3ogoSLU2vUptdz1/i
 6gWmCRqHy+K2Qn8hr4sZ2LBRr8eZ/GM8sB8V+8CJ6GvO5np5NRW+82AEX0FZlBCHnytA
 Egmnoiy3+dvbkc+k/FD2Frv+pBUWLRDaxP5t1aSgc5x423BztqtVsdnw6MnT+aN0qqjx
 ekAcOzszFO1ooyBekvtYuiSQwnJnXroEvP6BMFQ3SEFbMYte7I+4bRToCOY0tZPDyPwS
 49Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796408031; x=1797012831;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QZQbWc5h/Cabro/Xmh2sbC73YjU8cRIUwlm92Foat3o=;
 b=AkPsNE2iGCH1jXzR4Eq93Ab+mdaQC+Of78vx99i9xkGLK8f7d5N35m0+a3KC++I87f
 STdTx34ZsVl7q5JqxjdAxs67sunNI/0oRtdS/uVTImBo0kzJw+hFiAWJsxqOQgAgnVqk
 oXapMGTFhRz7K6bZKzaQ+99bhSFerM9EuZ19L2w3t8siwCAoNSfnkLxOgSH99FCQTxfW
 j6Vi40bRDHeIvmL/Zb45oOOmeh3EMJYUt+teBFvFfKZoqbKN3AVkpKM3wHTpPXGOMfSV
 9Thpc2Nus5rMki7H/49P+9xLXj0dFtfoxJzb1bhQ3QEkf9yKglU2VLC28VNmHznVDVP/
 VNWA==
X-Gm-Message-State: APuU4Z+/QpaMISkdH5nbiabBR2fbl9812YLWyq6E5jsViqUyJ8GqdHoe
 O//JMRCQkIru/6DmOH4McxMPtx9rc2iZ3ts95Wxk9ePsnCEyhwRcU3/ins51hIrE9Go=
X-Gm-Gg: AZFdTZd89vXYu1wELOaPoC1CLQjlaaZImdvBtOfPNZMit3zkx7kQG6HKI6EjrpQaRz4
 b7iccojnGbikN9EMn2ad27cxJBsdCcLkxhnUNmRb2XGi/oJFGBrwO3opbiKlmbKAW0ShcqdtkYG
 J4lioLy9y8jHcBImQyZrwp22zk9z6RXKVNvj+TxDW5ZNkoS3KwrG7FwvMASI3S8I5ihwaK+fGUR
 uD5XwHbPfpI7crJZHGFt+etZIIf5mF3Qd4H1Qo3OzGJay0T4dMQ8xl+WVWBeQ1Q0l6SH2G4bXY9
 w9M8SjSHBWz82SUo/Hqk6duGvIP0cr7OyWzvJnp77fluULAcmkJuJ/JWRXfbXuE1l7aklow1voa
 cQ+lTpU6I8CUzEq788+iPKkUf9f18PGNGHrlPxPzQloVdnnxGkM+GoSxFz16QoiMQGEuSs/7ewX
 di/mCVTIMXYeKXTtSM6Pl2tjpkTr5wvD4BnNJPl1UsAUwhqll2hSOCjI0XhMqiOdpNDE5oYUMIc
 smGFKna4E0vRfEmku7SdadjYVmKBGdN1+m1zBl0HeZNn0XmKCXIAEwjQfxeaRerbLwCHMdzYv6O
 VqYKny7nCTRLvAmMliIMoXqqZbZEvib42PutF7kTKGGbHwz+I9yxrb1Ck/NbpdXSO3E1HKw=
X-Received: by 2002:a05:600c:594c:b0:4a2:f58:9a82 with SMTP id
 5b1f17b1804b1-4bbe19f3a1dmr101202165e9.13.1796408031062; 
 Fri, 04 Dec 2026 10:13:51 -0800 (PST)
Received: from artemis3.elfringham ([2a0a:ef40:ee3:3401:7071:3a81:cc99:9c2c])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174452809sm6915361f8f.53.2026.12.04.10.13.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 10:13:50 -0800 (PST)
From: Andrew Goodbody <andrew.goodbody@linaro.org>
Date: Fri, 04 Dec 2026 18:13:43 +0000
Subject: [PATCH v4 08/14] test: Disable running event_dump test for make check
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-qcheck_fix-v4-8-3cdf2e164297@linaro.org>
References: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
In-Reply-To: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
To: u-boot@lists.u-boot-project.org, 
 Kory Maincent <kory.maincent@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Andrew Goodbody <andrew.goodbody@linaro.org>, 
 Tom Rini <trini@konsulko.com>, Anshul Dalal <anshuld@ti.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Carlo Caione <ccaione@baylibre.com>, Yao Zi <me@ziyao.cc>, 
 Michal Simek <michal.simek@amd.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Simon Glass <sjg@chromium.org>
X-Mailer: b4 0.16.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The event dump script does not work on more recent versions of binutils
so disable it from running for the moment.

This is a known issue and was already addressed in CI last year.

commit 9420160a0d14 ("CI: Move to Ubuntu 24.04 'Noble' as the base")

The error is that in recent versions of binutils addr2line cannot get the
source reference for static functions. Whether the information is missing from
the debug data or is just a failure of addr2line is not known.

Below is the error log from running the test.
__________________________________________________________ test_event_dump ___________________________________________________________
test/py/tests/test_event_dump.py:26: in test_event_dump
    assert re.match(expect, out, re.MULTILINE) is not None
E   AssertionError: assert None is not None
E    +  where None = <function match at 0x7f0798574e00>('.*Event type         Id                              Source location\n--------------------  ----------------------...check .*arch/sandbox/cpu/start.c:.*\nEVT_TEST              h_adder_simple             .*test/common/event.c:', 'Event type            Id                     Source location\n-------------------- ------------------------...pt_check build-sandbox/../arch/sandbox/cpu/start.c:61\nEVT_TEST h_adder_simple                  :?\n', re.MULTILINE)
E    +    where <function match at 0x7f0798574e00> = re.match
E    +    and   re.MULTILINE = re.MULTILINE
-------------------------------------------------------- Captured stdout call --------------------------------------------------------
+scripts/event_dump.py /home/andrew/src/work/u-boot/build-sandbox/u-boot
Event type            Id                              Source location
--------------------  ------------------------------ ------------------------------
EVT_DM_PRE_REMOVE     dm_mdio_mux_parent_pre_remove   :?
EVT_FT_FIXUP          bootmeth_vbe_ft_fixup           :?
EVT_FT_FIXUP          bootmeth_vbe_simple_ft_fixup    :?
EVT_LAST_STAGE_INIT   alloc_write_acpi_tables         :?
EVT_LAST_STAGE_INIT   efi_block_device_create         :?
EVT_LAST_STAGE_INIT   install_smbios_table            :?
EVT_LAST_STAGE_INIT   tpm_evt_autostart               :?
EVT_MISC_INIT_F       sandbox_early_getopt_check build-sandbox/../arch/sandbox/cpu/start.c:61
EVT_TEST              h_adder_simple                  :?
====================================================== short test summary info =======================================================
FAILED test/py/tests/test_event_dump.py::test_event_dump - AssertionError: assert None is not None
========================= 1 failed, 1151 passed, 170 skipped, 345 deselected, 1 xfailed in 147.30s (0:02:27) =========================

Reviewed-by: Simon Glass <sjg@chromium.org>
Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
---
 test/run | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/test/run b/test/run
index 7c0263713c6..be8a7f4327b 100755
--- a/test/run
+++ b/test/run
@@ -15,8 +15,9 @@ run_test() {
 
 # Select test attributes
 ut_mark_expr=test_ut
+mark_expr="not event_dump"
 if [ "$1" = "quick" ]; then
-	mark_expr="not slow"
+	mark_expr="not slow and not event_dump"
 	ut_mark_expr="test_ut and not slow"
 	skip=--skip-net-tests
 fi
@@ -32,7 +33,7 @@ if [ "$1" = "parallel" ]; then
 	para="-n${jobs} -q"
 	prompt="Building and..."
 	skip=--skip-net-tests
-	mark_expr="not slow and not bootstd and not spi_flash"
+	mark_expr="not slow and not bootstd and not spi_flash and not event_dump"
 	ut_mark_expr="test_ut and not slow and not bootstd and not spi_flash"
 	echo "Note: test log is garbled with parallel tests"
 fi

-- 
2.47.3

