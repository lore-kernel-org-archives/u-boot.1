Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367FF606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 10:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hWkOXFrp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HlcNR6X+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0E5BE40F81;
	Thu, 17 Dec 2026 10:36:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S7E0ZzcmmLBb; Thu, 17 Dec 2026 10:36:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 465D140F84
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797503801;
	b=dSMlC02BPjp1IongBxrn7UMG6hopgIr1Cufle/5pHQfR9W1Nl6dy9TK5214XzbSlxmJM
	 CMqIKRpMEJ4HescdkgJVuWZsjBlYWUpXJI9c01xVMJCkJfyqAEsakBY/30PPJ4Cqaak5o
	 reCfHPQ/uohVGH3zfNvCK6xFKdf0OATWjWTDzZ7QigjtmqnIlpymn+C1mlXx2cmVv+o3F
	 NEc9Fl/tAErI1Dv2D54RRGschr36k+hLi9TeawWxEZr65s/pIWr04lqBU5YsKKHFZUz+a
	 wYxjJ1hvnluYlBaSd9H3ffFCAAZiK1DwQNsbhDSkKDQRwAur1pmaZIuKoIG32aGxrhQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797503801;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=cLKA75R0KCMMp2y7sCh+eiyS/q2nx0Jq7ETQKYoLNdE=;
	b=R8IZ62pI46VzEtrxAdOkC+jxtw7Z2d5+I9jvzTwANPWTiW+JRrz9URwyiDATLlz85r42
	 I7mzQ7gZnrwEtH2oTxzX84HRjc7JqiQAOrvm3itEQFn7cITzgilv7ZqQgKSNx0SxCshKJ
	 0q6EE7tO9tlFImQQ9x6h1+w9TZ/4UKoKx5DPmu+eXEP1j5LSUCLeAG0GNtG+Hylrndqw3
	 VoBZ9x7RtjwbKrOYPHGzN2sBpm7+379afPFLsaUjIU3Hd0I46A6IYuVRL8LhycgiJLK/d
	 9s7KJniDlW9ATST75mh6LkjH2Hqtx4mK5u2S19ZHFCRZ4y3LzUW655HRjz1uIkSUXYQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HlcNR6X+;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797503801;
	bh=cLKA75R0KCMMp2y7sCh+eiyS/q2nx0Jq7ETQKYoLNdE=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=hWkOXFrpztDsQxl7DHi6x0EnrpBJBh5iraYaxRqtnjQbYop+PvklO2CzNY79zdt3t
	 Y9FcqDaK9SLX2CmLqkT4+0OFQ3JjrDX4I6wHfkmZnh/t+rAPnFAi1LAHGcqaJBdVYo
	 Z2ZKapkeFg/AfaY3ppATb9Vks5KZxOPHe0o4kmZLbU1mWlXv0vN+ZrJxy3S+Q07/sc
	 40o4jWgAbuRqLZ7yb9Qa1YrHd7pxAiRTK91SG8WT1I1wa/gQ7tG6CQweLQowcImEo+
	 WBmVerfOyYlRJB3P4gQ639cWrQNVb9BEtbmSST7Y2J6/DNgGRhHSymhzWD7W/PobvU
	 5QzmGoG3PyDOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 465D140F84;
	Thu, 17 Dec 2026 10:36:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6DB91111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:36:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5056A40F84
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:36:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1zW1p3P4TZdZ for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:36:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 777B040F81
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=mkorpershoek@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=HlcNR6X+
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 777B040F81
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:36:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5E6BE60054;
 Thu, 17 Dec 2026 10:36:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 960091F01564;
 Thu, 17 Dec 2026 10:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797503797;
 bh=cLKA75R0KCMMp2y7sCh+eiyS/q2nx0Jq7ETQKYoLNdE=;
 h=From:To:Cc:Subject:Date;
 b=HlcNR6X+4pGij4pLXKPwzCaFUP4BG4DimTR9r2QJhBYQRHaH15dGvymUBcNGq+OtF
 tRQc8l0xgaJ79Ju20ZWIUdvl1tcZK8JJLWm6+yMjavkijQLigWcy28Qq5PSqziUIRf
 T58mC1NcWnC3iLrTm8ZXibbpSJCB1zaXvsBWYZoLMm0gqvJ++0ivenPQV+b8jQJpQ9
 Aa+H6N0Pd7N7RaMyFppCqKs9ae/JaDgiTDJXSkvKtKi1CENpe5GTafcGmMEx1CMZXZ
 DtB347lPMr99Onqoxk8P6DaA4x6QLWoA1aoWUP+BEu0cDeWMoNLZLlQ2ZmKGuRvxMj
 2X9kYddIKV2Og==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Oualid Derouiche
 <oualid.derouiche@kontron.de>
Subject: [GIT PULL] Please pull u-boot-dfu-next-20261216 into main
Date: Thu, 17 Dec 2026 11:36:34 +0100
Message-ID: <xhkdb8q1ombwt.fsf@mkorpers-koolstof.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

Please find the following PR for main.
If you judge this should go into 'next' instead, please feel free to do so.

Usb Gadget:
* ci_udc: Clear ep descriptors on probe to solve 'ums' command aborts

CI:
* https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/pipelines/2498

As mentioned in the next PR, I'll be out the 2 upcoming weeks.
Happy holidays
Mattijs

The following changes since commit 496cb67596cf83a0c75a9ccf138c6fb4069c730f:

  Merge tag 'mmc-for-2027-01-rc4' of https://git.u-boot-project.org/u-boot/custodians/u-boot-mmc (2026-12-08 11:55:32 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu.git tags/u-boot-dfu-20261216

for you to fetch changes up to c398ca4d4a4369f5168ea72bfab6506fa2951869:

  usb: ci_udc: Clear endpoint descriptors on probe (2026-12-14 10:57:16 +0100)

----------------------------------------------------------------
u-boot-dfu-20261216

Usb Gadget:
* ci_udc: Clear ep descriptors on probe to solve 'ums' command aborts

----------------------------------------------------------------
Oualid Derouiche (1):
      usb: ci_udc: Clear endpoint descriptors on probe

 drivers/usb/gadget/ci_udc.c | 2 ++
 1 file changed, 2 insertions(+)

