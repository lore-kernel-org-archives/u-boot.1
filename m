Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1679F606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 01:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gXQiq6GZ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=gZ1YzZI/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5D287606EA;
	Tue, 22 Dec 2026 01:05:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KYO6M9F84vR8; Tue, 22 Dec 2026 01:05:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D9AAD605ED
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797901555;
	b=mgaG99gVQokPtTgM6BjV4rCD3F4tCt+dRfD4KGb3Yo+5Q/Gvtj6t19LBlsjMh7LkkcF/
	 vzfotQ1tlcqBk/DcmnTDpRNgt8QPWxXNQe4r9+4eYUFIv32xETTU2ANfg4DEX6xSNkzS5
	 tV0T6dUWjyA5VWCkyf+nFCSI3HgGn/NU0oKM11AOH8eBZhL5i3T5VP/7r6shlrGD3qsR3
	 90zgEDm/6uKs2PJd/sZxXQzecuTOea2vrDkf2fvCUmBqjVWLRKBRLsbDFDY7PjgCfzAKR
	 Ziw81vHrvGKlVej/gM7H7r2QvSoIjFAoeqv9QtUaRl7icPARApvby/N2q7MJglNOR9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797901555;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=0+rWYgg5W44/FRxv2B7Hi3iG65ycG8Ze/Uc0g6c8Xh8=;
	b=nHVaJIDU41i5Bum7SOMrI9z3GgFG0cYgnDZMP0cbfzi/Wqafo8jq3P1QK3qdsuonAGML
	 ydctxUJvSh3MwJuGiaa3y5x+Y2URaw/5fOHk5WqPSXChHSq+KC4oXBlob63LXUTg0TZzz
	 PqrKvPf2Qr8uup0UEgjVrmFWC2GpGbIhztXdFGwIn9s1R81p3fB4/jjPp/+3KAcph+WYk
	 rdj7nBXb/q/yMZKPv/I4HKGaohGOkcogXh1AIGNOk2y1T2+pPmjck7wWY6S/2gMkt2nDC
	 m+pAoovCJZnRly0wP/FWsuXByF6bhu68wTzofcdg2GgomG8LccjS+ScsLN9qOrLCWPg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b="gZ1YzZI/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797901555;
	bh=0+rWYgg5W44/FRxv2B7Hi3iG65ycG8Ze/Uc0g6c8Xh8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gXQiq6GZ1OwmnXI/B38WRUYsjrprt3/2/yPmG31DpZenPEBNQfHSXtz7fDFjA7CN0
	 KvPvQ7B6189lTNqn9JnOF2iVvhxq2qkSVcMM3z3lH5vcSDFUo7SJKxTfJ+Vr43WAaz
	 Il6XcSZpitt1L7pSiv7jdipYGfIEZn6zojfc64nVAWCJqA6cDBFwiUG54LmSlRkLRY
	 qau70SgJmSqRYlHzopZupDhQrYTwooSKTCzmQjIk8IKDcKXsxTmr+1aSbod1f4rBLA
	 UmVNNlls5c/tsHpWKV4yy5RmFDyIhw649jt1FFwxPF/KYzbEfm77Aq0Q9FkDJR292m
	 KqcnY4Eex1/pg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D9AAD605ED;
	Tue, 22 Dec 2026 01:05:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 816AB2F5
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 01:05:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 69F04605ED
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 01:05:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bn52hSiNdKO5 for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 01:05:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 51F09605E6
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=136.143.169.110
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=136.143.169.110;
 helo=sender-pp-f110.zoho.eu; envelope-from=iav@iav.lv; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256
 header.s=zoho header.b=gZ1YzZI/
Received: from sender-pp-f110.zoho.eu (sender-pp-f110.zoho.eu
 [136.143.169.110])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 51F09605E6
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 01:05:49 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=gZ1YzZI/yyKOKZJGMlo3N1lEvD7n6WX+iCBl9chEHV4o+YWEOL8iVPLsewEePtFNcqWg3iDXl/wowNE+8/jkftY8QhRcGp3Wt1l5Zaw3/0WgKzg4s5Px6K8SCSeiqWEXZcTGLUvRnMkx+hqfv0EpQzusRsF4NEPi8KsHDWigmBs=;
 c=relaxed/relaxed; s=zoho; d=iav.lv; v=1;
 bh=0+rWYgg5W44/FRxv2B7Hi3iG65ycG8Ze/Uc0g6c8Xh8=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797901531008450.5568905960163;
 Tue, 22 Dec 2026 02:05:31 +0100 (CET)
Date: Tue, 22 Dec 2026 03:05:29 +0200
From: Igor Velkov <iav@iav.lv>
To: Chris Slothouber <chris@praqsys.net>
Cc: Quentin Schulz <u-boot@0leil.net>, Tom Rini <trini@konsulko.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, iav@iav.lv
Subject: Re: [PATCH 1/2] rockchip: rk3328: Make WDT and TSADC trigger a first
 global reset
Message-ID: <20261222-030335-re-ba03778d@iav.lv>
In-Reply-To: <20261210013733.576688-2-chris@praqsys.net>
References: <20261210013733.576688-1-chris@praqsys.net>
 <20261210013733.576688-2-chris@praqsys.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 17:37 -0800, Chris Slothouber wrote:
> Set both bits in arch_cpu_init() so that the watchdog and the TSADC
> trigger a first global reset, which resets all logic.

Tested on a Pine64 ROCK64 (1 GiB) with this patch on Armbian's
v2026.10, booting from SPI flash and from SD. CRU_GLB_CNT_TH reads 0x3a98c064, 0x3a980064
without the patch. With the Linux watchdog left unfed after a panic
with panic=0, the board reset and booted on its own every time, 3 times
from SPI and once from SD; without the patch it stayed dark until power
was removed. A TSADC reset, provoked by lowering rockchip,hw-tshut-temp
to 50 C, behaves the same. After a watchdog reset from a cold start
CRU_GLB_RST_ST reads 0x4.

Tested-by: Igor Velkov <iav@iav.lv>

Igor
