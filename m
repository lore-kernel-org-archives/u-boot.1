Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552BC606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 05:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iagI0Mlh;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256 header.s=s1447476 header.b=EAifj+J4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 17D14402B3;
	Thu, 31 Dec 2026 05:58:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7UIG7RPtSEcY; Thu, 31 Dec 2026 05:58:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6BD0B402FD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798696696;
	b=QINZlwfvMt5mCMYhC7x2gftf4ILr3mGWg9C1dFcc9d6hnAedD1Taz67SD6G5k8aCp0lS
	 vZzpM32ml3HCV+9SbCSN+J1SGRcm4F4qK+9uAxM5BMTkBjz+7PeKt3RdplaXcURs7aYuK
	 ptqWqOIjsIsXFnkqp9hKfPZtyMz2/0M6c5PzEb0ltyOqzgDd10eQqs6k73KUqJi1wpF91
	 UzvhCWTtNAkqVVuq8j37ESDzlKYiOM3guIOnEnTaMZR8zA+8xSE+gTKxRzC/LU7hZkIaC
	 a7z+1EVlZ0ocPQ6sjBFALXrjDrVE/pBCWeK3IbYS4s5GzlI0zqPdpETSIKnkvkdRuIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798696696;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track:X-Virus-Scanned:X-Virus-Status:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=YMz2+M90vDj54DVG8LzdZiY03vXhrgapub40fWTj3g8=;
	b=V0qbSvgmwDOO1vdiSUeRaVdIZQSvzO1aOKKBVooRssn3rR/GE5RYF/mPNEREt4ZnqPB9
	 EtTnukw+A2Gt5Wjlb9s0m/NjL7HedC1ZoWzoXB6ZyvLkCugjMKDiIYtPeLocE2K7+obek
	 jUvXUAtK28EhUmFFORkSpAutHIT5wbjFmim7i20samxP59z/8Dxw2v2YeOrq/li3apFB8
	 TS5xE5z31MlClCpRYcGycObCAwkhS0u4uS79Cv/Nk6Wol1rkoePHBY3SYBSzNhAWqsHIi
	 DoEoC+jbzWDMRv41QwSuMBqNrupg+sfXTspMDxVK8/yzPL5+CBHZ2xfNN9RL3AwbgeA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798696696;
	bh=YMz2+M90vDj54DVG8LzdZiY03vXhrgapub40fWTj3g8=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iagI0MlhtfE0mxnUK35IrtGmK2YFhC2AVM3PUd/Kig4MzM/6kcAWaGjcM+wdwIEMM
	 Im1GgbpFeMFO5jxsA5jjRJ0S1LWfhddCgwQvY/Bkx+d+R7xImiTmlZLL+GYt0hT19Q
	 KLFzTp/oFrLnAvW5duF3drXZdZYXdkqKJ52snUQBkIbw7ae7ckDzpFPuhOQ9H5c5tM
	 RmL4CSEDOuLE5VpRKke83g5zk/ttZ/0BI255kNeeS9VnQGxsak+ohR1J182UgKudge
	 kLQavz34pScJS88e3UHkVyRK+t68d0zjvTnp/AloEKYAVv3niC9ly+NAiTddmCmbNN
	 w48ruCT7vpeiQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6BD0B402FD;
	Thu, 31 Dec 2026 05:58:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 01B571A6
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 05:58:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DBD6F4007C
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 05:58:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NoRMnTV3tSj0 for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 05:58:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org AB6F740042
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de;
 envelope-from=bounce.hj6k27tep7t6wf0=y8lqst7px489=xegvpqoquvj5h0@em1447476.vominov.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=vominov.com
Authentication-Results: smtp2.osuosl.org;
 spf=fail smtp.mailfrom=em1447476.vominov.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256
 header.s=s1447476 header.b=EAifj+J4
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AB6F740042
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 05:58:12 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 551F5847DD; Thu, 31 Dec 2026 06:58:09 +0100 (CET)
Received: from a5i151.smtp2go.com (a5i151.smtp2go.com [170.10.71.151])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 54C7882FC7
 for <u-boot@lists.denx.de>; Thu, 31 Dec 2026 06:58:02 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=reject dis=none) header.from=vominov.com
Authentication-Results: phobos.denx.de; spf=pass
 smtp.mailfrom=bounce.hj6k27tep7t6wf0=y8lqst7px489=xegvpqoquvj5h0@em1447476.vominov.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vominov.com;
 i=@vominov.com; q=dns/txt; s=s1447476; t=1798696680; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=YMz2+M90vDj54DVG8LzdZiY03vXhrgapub40fWTj3g8=;
 b=EAifj+J4YGhzXHoP0bP4oItuH1zr9pWIaZnX02JDUCU/wIVSt/ttLamiMG6ODGsZCTKSq
 pywWcuhXtfTC2FH7K5QRaTF3m0DrlVHWEEKIzhYv6E8Yu6SwnT1eXTU2BtT35ObuX+Kba5j
 j9vr4zQ59H2Q29l1M1328o9zgGm8zyAXUCEaXYqCOM+e9QvLuDaGbx0DfZOaLY/gz8SKmqr
 djmD/LEsQHZnslWtq+5bxbLnWAevkBLcXpIzWJf/v07Hyh99sibzCnUSLLpOo9W4X3X6dgy
 8YLay1ODS7Zh2HYGgLase+K8A/zT8Rw+ypj+D4I9RZoAJOooBDbKM/Mss+Og==
Received: from [10.145.253.50] (helo=localhost) by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
 (Exim 4.100.3) (envelope-from <anshul@vominov.com>)
 id 1xj9Ag-FnQW0hPwGwM-Z6vl; Thu, 31 Dec 2026 05:57:54 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 31 Dec 2026 11:27:45 +0530
Message-Id: <DNYOR50QEPNF.MJP9YNGZ5RTF@vominov.com>
Cc: <trini@konsulko.com>, <ilias.apalodimas@linaro.org>,
 <ryan_chen@aspeedtech.com>, <chiawei_wang@aspeedtech.com>,
 <BMC-SW@aspeedtech.com>, <joel@jms.id.au>
Subject: Re: [PATCH 0/4] ast2600: spl: OP-TEE handoff and TZDRAM protection
From: "Anshul Dalal" <anshul@vominov.com>
To: "Prasanth Kumar Padarthi" <prasanth.padarthi10@gmail.com>,
 <u-boot@lists.denx.de>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261226190320.179319-1-prasanth.padarthi10@gmail.com>
In-Reply-To: <20261226190320.179319-1-prasanth.padarthi10@gmail.com>
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>
Feedback-ID: 1447476m:1447476aU70_kv:1447476s2Q83y_3jd
X-smtpcorp-track: 34OHKahqYPYm.3-86YJtfm3bX.WSsG9QeXpsC
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-2.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FROM_FMBLA_NEWDOM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_FAIL,
	SPF_HELO_NONE autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun Dec 27, 2026 at 12:33 AM IST, Prasanth Kumar Padarthi wrote:
> This series hardens the ASPEED AST2600 SPL boot path for OP-TEE:
>
> 1. Return FDT load errors for non-U-Boot loadables in spl_load_simple_fit=
()
>    instead of ignoring them and updating spl_image->fdt_addr unconditiona=
lly.
> 2. Ensure the secondary CPU mailbox store completes before SEV in
>    lowlevel_init.S.
> 3. Release the secondary CPU into OP-TEE instead of jumping straight to t=
he
>    normal-world entry address.
> 4. Protect the OP-TEE DRAM region in the AHBC before SPL loads the OP-TEE
>    image.
>

Hi Prasanth,

I was going over the series but had a few questions since I'm unfamiliar wi=
th
Aspeed SoCs. From what I could gather the boot-flow goes as follows:

  Non-secure | ROM -> SPL -+-> U-Boot -> Kernel
             |             |            =20
  Secure     |             +-> OP-TEE --->

Who starts the secondary A7 core?

Is the secondary core started in Secure world?

Could you explain a bit on the role of each of the cores during boot.

---
Regards,
Anshul
Vominov Systems
