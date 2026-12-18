Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF4E606A32F
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 10:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KAgUYJnu;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=I1mzdHwk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 90351608B9;
	Fri, 18 Dec 2026 10:24:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gGC60l4nP0l4; Fri, 18 Dec 2026 10:24:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D1D256071C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797589466;
	b=M8qpGWd8vAgItx0YO5fpP+ApRrEI6K0OqGS4tw9iOPwoRvvuRGDd8QGIvuOo/b2mbOza
	 o9S1CxCN8LOCNIKePngrKULVBsriZLWlDJ3Idw/SCh5cX+JQmoftYwesC1w0XUdXZY4ds
	 7JD93z+MWiQj3xK34QrTg3pXD4KrFK60sSwiq8BV9E0YbApJHLVxnEyWlu6xLKRRzD7H3
	 FtdTy5lPPk6RMX0PK++y3fY2xKkRh2KPGeHJzjP70A95jUtSXs3ZTDNBeYsimQKB4O1LE
	 YjBY6PsIs0J42k9GP478Vra4ANHiHDv/Za9DXzWzQwsOeTlc8EKPP8F/CI1XazhooiA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797589466;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XP9VB9Iv+yheK1ulvhWEJlEG8Vcj7oK4iEdajOPpRzw=;
	b=gXOGaBFzZUddRFJbfVNkRyFCLwGEvcIFdqHDdyX3cMaHZHbF5QSssL4KtEz+M+64J94P
	 LciUwyqN57UIQHwIUJvQ756VUHpIDKYO5l5f9RVeiXJ+WcBI/J7CR6zvp2URqh5BhL8Hn
	 +s5c0Z9ZfeeuE9FT1eHW8OETB0ZLWVR6i6hPLdGQP0V+8EmuJIdG4jWagES/r6lapvfv5
	 Nvqr02KUBRQ9AzYIIwz8avrEve06Cqnj2BmjjE1Llgfzx9xdszHt1TPnR3YGAEE73zh9K
	 KBgwrzC6ggq+vPuT3PZZKEgqfQSXftoZXGTIu7rsPGi39TIeDkTrzd1Gad5bgACYtUQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797589466;
	bh=XP9VB9Iv+yheK1ulvhWEJlEG8Vcj7oK4iEdajOPpRzw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KAgUYJnuRkkplIAGYtvoVQdSevbyLVz934danGAfmG8WAtIE80NZO5nsNU3YAhDVp
	 solGhDvnMzf2p+x+djbuuQIySUSiaR306tMHgr3dorv9DjphPNDFudR4DyZdyBEW4P
	 aHups2zu4ea9Pt3CI1ywnqTI4632kdAu/0f78YbEnddnkP0+rbY3DszqScJh3+lTFB
	 yB4qKPEsc/4mIATP9htelVq+gNXa/5Uqn3yVgdX8y8vSwZ/f0CcyG9/UBZ8NSgdrPu
	 qCrF784r6vAhUdFY1fijU3j3DsGE1QgOcAzaisnc6Wx8zU3bfbP7D6W32HGlchjsLI
	 RjnUlhI5T37mw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D1D256071C;
	Fri, 18 Dec 2026 10:24:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E02241BF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:24:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C617F822CB
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:24:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xxHl0LaZ2A_u for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 10:24:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 39122822C9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=80.241.56.151
X-Greylist: delayed 81 seconds by postgrey-1.37 at util1.osuosl.org;
 Fri, 18 Dec 2026 10:24:22 UTC
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=I1mzdHwk
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.151;
 helo=mout-p-101.mailbox.org; envelope-from=stefan.roese@mailbox.org;
 receiver=<UNKNOWN> 
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 39122822C9
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:24:21 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jrP021vRdz8vXS;
 Fri, 18 Dec 2026 11:24:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797589458;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=XP9VB9Iv+yheK1ulvhWEJlEG8Vcj7oK4iEdajOPpRzw=;
 b=I1mzdHwkB3zXNQPQ8ujW3Q+5ALUQnOcQ9SNCJr6TTOArVs1asWlQybje7ypSi9uLyJgtn5
 4sZ+m/S9yrtiB/CpYTAWAa8K4Ymsr2dc7JZ+WVXdx73CeT18ZI47EkLRxy0X7mvwKLHfIE
 YSeTc0Z9Uv9IWc06qWC3phnxHpgOtYGgLouR9CKFvJng3vvlIz0TbrpQMxlGcIPKMVy+hl
 0+ivvVShe7L68YVGD+5pafORp401nhMOWGY+Xoxt+tORArhSGAHcGLRwzI71dtx1wm7ByR
 mVqrl25iP0IzZofHI87zM1dl2EA1UyOxYRh87dMcjCu+DASMbqJ4jSdavlRU7g==
From: Stefan Roese <stefan.roese@mailbox.org>
To: Teng Wu <gigadevice2025@gmail.com>
Cc: Tom Rini <trini@konsulko.com>, Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 u-boot@lists.u-boot-project.org, teng.wu@gigadevice.com
Subject: Re: [PATCH] mtd: spi-nor: gigadevice: Add support for GD25/GD55
 series flashes
Date: Fri, 18 Dec 2026 11:24:14 +0100
Message-ID: <20261218102416.1525316-1-stefan.roese@mailbox.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179758720487.293179.11850013460620633377@gmail.com>
References: <c03010a7d5ab426f875a75ae23c586cd@gmail.com>
 <20261215233528.GA604801@bill-the-cat>
 <179758720487.293179.11850013460620633377@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: xwyizdpwte48fgjudf7hzap5un4fhznt
X-MBO-RS-ID: 200522f096f446a38d8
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Teng, Hi Tom,

On 12/18/26 10:46, Teng Wu wrote:
> On Tue, Dec 15, 2026 at 05:35:28PM -0600, Tom Rini wrote:
>> So this makes gardena-smart-gateway-mt7688 too large to link. Any
>> ideas Stefan? Thanks.
>
> Could you let me know how you would like to proceed? Is the plan
> to trim gardena-smart-gateway-mt7688_defconfig to free up some
> headroom first, or would you prefer any adjustments on the patch
> side?

No changes needed on your side. The board was already down to 10
bytes left on next, so any small addition would have triggered this.

I've just sent a patch disabling SYS_LONGHELP and ISO_PARTITION for
this board:

"mips: gardena-smart-gateway-mt7688: Disable SYS_LONGHELP and
ISO_PARTITION"

This frees up ~17 KiB. With it applied first, your patch builds fine
here (gcc 14.2, next).

Thanks,
Stefan
