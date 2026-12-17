Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5FD6606A338
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Klvw8I1W;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+wVIBWm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C396940EF4;
	Thu, 17 Dec 2026 08:55:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qZc1ucHIbXbg; Thu, 17 Dec 2026 08:55:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2EEB740FA9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797497733;
	b=gXCT/h3hYM2RgTJudB6wlGrgnENZdIpIhs8INr5H3duoOz2tayo40ulYl+N90KyPZG9u
	 uUjdtIDCM2nmBp6Ny4VfL/vAGcnVEtzUXrxxZRv5GyOO0M5LftXGpI4ggv9huIo/GD7wl
	 Y/bwldr/auEowR8yR7Ua2OY5RLkvAiflEQ5Iwv9MH5WeCqUDYRvu9iZr10YhIl08FRkKQ
	 0sFHSxVIW22cPieFcvTl+NEFBDwWBXGsiMMcsQtzFttJmrUmVrm8SGAkO6TejmS8vmy8H
	 tbw8xoyFGYCXSXmezSd1JukvLva//iQvazDpNARplxu7Dm/nt/r0Tw2NeLQwNHNlloA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797497733;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=YfKZHANactE7djnX/OFoTDgjewCXOt1yPUZiuUYJdM0=;
	b=PCnOAWeZGQzpt4CCZGBv1z8hvriWS8zmSUufA3ipl3BZ1MUQp+qEkPiacG5HOPSEBMGQ
	 GbiN9mX3DMszYPOG1yKVNa+/V79hrODjlO0+duLCv0iyAQ1DFknYjjfnGbzfZR+6p5Bfc
	 mZstqPisQg6GBqUbNgfA0XX4/1EWff5pRF8S55OMnW/2F0zit1F1TZN+0JnUm2S2b6UII
	 TG30W3mnfR6gfcv6sw1dSazAYIbeaV6KB7LLShjuzRwCUAzRv7cBKGj3Z/FuwH+WG1017
	 rgcvy11J0x86RVhMI+t0mXIKzAkI7vgIl/XdzSYNhl0YkIjBJorIBtzmVBq+gObzV1Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+wVIBWm;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797497733;
	bh=YfKZHANactE7djnX/OFoTDgjewCXOt1yPUZiuUYJdM0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Klvw8I1W3ClTcpJTKbagqVe4+8QKiVOJqSH2jxpBpAQvQjqMZFRBEIl+87wLxZBNW
	 6DChDsS/4LFHI7o7WvMA0LJdguuqXP1GAGlXsAyp5XpUA2SDhVD0kXKrc/TR2FIYF+
	 Z7CKARd45WMF4pgVUQ6yGGKRKdwtuNPVzDMhPczoWQKgVmX76fQeEy0xSkJUHm9t6p
	 JnyjBiIxQkW1Y/AmmJ18NnbUSRr4jKoSS+Rfm9+6bgPAa1LBWOJh0L41d9EjmayTkl
	 EL2yHyvKjP8BB2LDayC57n6D23isv9KKnKym/QesZUjnpBtGg5efR4jmhxcLm7jom5
	 20TY5nvwReatg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2EEB740FA9;
	Thu, 17 Dec 2026 08:55:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7C5771A6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:55:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6E40A40FA9
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:55:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0TkTK1U6RVY3 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:55:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BE5F140EF4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=B+wVIBWm
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BE5F140EF4
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:55:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1D74145B32;
 Thu, 17 Dec 2026 08:55:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 659D51F00936;
 Thu, 17 Dec 2026 08:55:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797497731;
 bh=YfKZHANactE7djnX/OFoTDgjewCXOt1yPUZiuUYJdM0=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=B+wVIBWmpz3UOGa/fS5WYfA2/OclhgP73Xx5SYCeovaii92ULUgqWE1r5b4tD6Z2n
 jEmYs2XtQPeSWFpV+0FYGRxf9aav6ENYxhdCUitHkdokeff8bSJzunXkEWxA8uzrDk
 SUFEkAZTcoGi+/cuZ2Rau0G5EPD12jQe7MwR9heuZ9c4vCGHvN+nloc7B2jqnRs9Vi
 kuYiy4FbFB3FKVOncoKLXPc6kaw+K4RxeYy2O7QXw8rKROOXIxafJa0e8imGs2ORLJ
 nAi/985pyYOPm0w4hi44LM70FdS4dcMFM0OBXfHS08NW8FTELYK0B2mhFUZWugOSrX
 cM6ZiIugTQR6A==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 10/14] configs: qcom: enable the firehose command
From: Sumit Garg <sumit.garg@kernel.org>
To: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>, 
 u-boot-qcom@groups.io, Tom Rini <trini@konsulko.com>, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, Johan Jonker <jbx6244@gmail.com>, 
 Vitor Sato Eschholz <vsatoes@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, Simon Glass <sjg@chromium.org>, 
 Mehmet Fide <mehmet.fide@screeningeagle.com>, 
 Vincent Jardin <vjardin@free.fr>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Biswapriyo Nath <nathbappai@gmail.com>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Daniel Golle <daniel@makrotopia.org>, 
 Rasmus Villemoes <rv@rasmusvillemoes.dk>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261106-firehose-v1-v1-10-e7591c12fc65@oss.qualcomm.com>
References: <20261106-firehose-v1-v1-0-e7591c12fc65@oss.qualcomm.com>
 <20261106-firehose-v1-v1-10-e7591c12fc65@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:25:11 +0530
Message-Id: <179749771127.26825.1361968161511264437.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=247;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=hJx+IRP+OVFtRMZc3kTEwN6mk+XwlbLOKZ7Hrs2LWqk=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVFxfNP7fKdp7N69tJK8+G1brO2Xh1TVroYjurbK5jx
 zzWiOc5d5SyMIhxMciKKbKkfv02bZvQv9pQqxM8MHNYmUCGMHBxCsBE9vsy/E+zezLhlXzHm2l7
 RJsnrnNfbSmopajyaivzPZeJpx9PZ9di+CvK3225rsVd/dNH+/LN3w/JT6+pSlryYmejjv0Wxic
 m8xkB
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Build the Firehose function and command for Qualcomm boards.
> 
> Signed-off-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
