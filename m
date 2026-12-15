Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42957606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 11:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hdQ9g/P1;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=czMpuExc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0FFB440AA6;
	Tue, 15 Dec 2026 11:39:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sGF03rsoWYpx; Tue, 15 Dec 2026 11:39:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A7FCE40A77
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797334792;
	b=S2XXuj1DHzSKtAQw4Q8X8DIvwwsYUegSs/aRkPUd+qKEx759fIRdy1AoRz/GGe3xek/M
	 pxi6TLw2VdMzB5+lbHQM4AJzliY43/B+EIDog/zGAJBTljNvhEWD3UibyhpmGcMIWItrM
	 jQXYZAahPYjfM40ipotohtPzku480ja6ns+xAl9I1JsFEY2ZNVAC2fNBECDqRxxJgUF/v
	 /+/iQtiRZ6/MgXYNuHw6hlHbqiyEm59jJ9hNRBvauSAZcEs6LNCR2tCCX7/kjMy1PshmE
	 IevgcAFkKueWZWjtoc+YBK85bMG97aTTZZMWSk42Ey4TTioOsMNxFAl5+vYnfXxP1RQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797334792;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gKkrtmw7EcGjOulH3nCNfckJ1mycsGlGUwmjdbL2Dr0=;
	b=rWmzJjZ2cy53+7o2xwYhndmLWK92qdhN9ko4a+iHyEQkydOWOQmFItSHKLqEWvtCPBoY
	 CxpNNx1UAJIPzPFgO+LCEreFoTHOzZrb+RqawM/aIjPgtT5uSgDGX4h6QH/cNCehZHRiu
	 kDc2bWRRsUDUCpfeaTFerR9uZ/RjiUhRhqniZZw7c+TDyjbyhCayRgbHKsW5hMKJu6HeW
	 YxCNFCZJxhuTkR0iIOOKXXl+2Q+QR3VDKzWjazcaV0Oq7o7bXlQKcMWzQQgUE7lj+4H3o
	 QhgjxAg1JbpuHXqEaqlmWmjzOQn/DeadJz66LQCtfC83RAmy7281fcvURcjN7LnQ6AQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797334792;
	bh=gKkrtmw7EcGjOulH3nCNfckJ1mycsGlGUwmjdbL2Dr0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hdQ9g/P1oa3JcYg4hoR7AZCLPfPR1VlDos80BNv52zpnIICNPmhoV4HxME0HxZ6Un
	 pI/0Lj30N8ya7ZPBN0KumAHz4guuk+lR0frbePnV3GZ4JfAN/+x1ShnsP4C2FTqFVU
	 8rClS/DJhub1j30BPkgdMeTb6yp/rlzxMEiIE7Y2zpxyTh3FrDJSbzPYHbDv/rmj7T
	 rm0+rninWMgC0EsNXrA4nE97ZJoy+AKlNryEAvPSzqZpNkH4X2rZj1bocADF0GZ6Y+
	 AaXEbdHX4Zn1SeuCRBzpYmPeprfFB7V4xnJ5Uc4nqZJCwUZo/T9w4Zt9LL+N2kw/7Q
	 x+bX55UcDY8yQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A7FCE40A77;
	Tue, 15 Dec 2026 11:39:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 30E8CD3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 11:39:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 21E9D60ACF
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 11:39:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d-g2fIzEjigP for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 11:39:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2A167608D6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:203:375::28"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:203:375::28; helo=mta1.migadu.com;
 envelope-from=bradley.morgan@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=czMpuExc
Received: from mta1.migadu.com (out-40.mta1.migadu.com
 [IPv6:2001:41d0:203:375::28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2A167608D6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 11:39:47 +0000 (UTC)
X-Envelope-To: u-boot@lists.u-boot-project.org
DKIM-Signature: a=rsa-sha256; bh=FT6NlaaBwavcWP3304vdMdd567Z8JEkJsMfyaL+hsJQ=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797334785; v=1; x=1797939585;
 b=czMpuExcXsBWGqH7uedw9Bdqd42AX3xet8R0vat2ttSo/kuLkeG1LROEb+NzLd+HesjQxNcJ
 V4DtDzherjfxAJmnhJnJZutbCVHYZq+GD+3krXC8OfLe2laCXfLkFFDh/F3lEEYXjhPJ7Bfdwzt
 Y+D64X3wZhjWMh3G+CoIokaI=
X-Envelope-To: u-boot@lists.u-boot-project.org
Received: by mta10.migadu.com with ESMTPS id 382c137a2ad1fc4c;
 Tue, 15 Dec 2026 11:39:44 +0000
X-Mizu-Trace-ID: 382c137a2ad1fc4c
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Tom Rini <trini@konsulko.com>,
	Bradley Morgan <bradley.morgan@linux.dev>
Cc: u-boot@lists.u-boot-project.org,
	Christophe Leroy <cleroy@kernel.org>
Subject: Re: [PATCH] powerpc: bootm: propagate cmdline and bd_t allocation
 failures
Date: Tue, 15 Dec 2026 11:39:42 +0000
Message-ID: <179733478268.2102702.13331772798431313350.b4-ty@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202193101.353433-1-bradley.morgan@linux.dev>
References: <20261202193101.353433-1-bradley.morgan@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied to main at u-boot-ppc, Thanks!

[1/1] powerpc: bootm: propagate cmdline and bd_t allocation failures
      https://git.u-boot-project.org/u-boot/custodians/u-boot-ppc/-/commit/f07e122cec990184f15ef9dd239785f338283032

---
Thanks!

