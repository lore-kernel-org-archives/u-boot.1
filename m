Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72747606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 01:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xkym/kU8;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=UKx+Bmn7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2C9FC60901;
	Sat, 26 Dec 2026 01:53:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AQd2MnA2gaPg; Sat, 26 Dec 2026 01:53:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4826E60787
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798250035;
	b=U85FqfQDE9/P7zIsLiZGzWWJb5IxsPzEaTzfGm+qtcgpnmdUTgLwfiK9OTjig49QgfYS
	 VigBldxNQ9ta8Hg5kzfh2q9qwS/ajwLIlcrfsb0omRelxbGmRLJOAIpwehxNw4UXARFvc
	 MQGGBrlrc7fhr9qkRQ49rE4cTTOV/KfryVzMBk6qYeb27fCVWocdLCRvLJPQKtSGu0MNc
	 o/MNyhWsL1jk1TmjAcjJcIfDWsUV+2hK6SQ8uXoEUaOQcTa4VMkoKQOUuy/jCFB2eMkRP
	 4+wXF6RavHGadx8LCBqoy8IRP6l1aBe15iYMwNkS/nHUOJpX9Ub+VV7z5MteLVQjpWw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798250035;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=B/ONvKuWk/0JaALf97Obo0ju4Tf7pM23pIAUnPupXY4=;
	b=Gl1ybjweVVVaGCKeiCGBp5aZd0iI7Sl8xsXXRlbJ45sXFWazErxuwc+JSgNPytSYasEg
	 aQkq5PirllA/aiwqEnvg1DiaT3wIStPuyhKIq4EHErBL0olsxPo8BZ7bon9P8Xg8kul8W
	 jppOL0DFo//iw5i4v7ZIW7P+MtyaE2eHsj40OR0bjUI9HIw3CZhdSGlRK5S+/WT12UdG5
	 pMDPUdKVka8UNVES5s9F6fvLHB+01HUyAmB31Y2JHe2WHg4o/q89qEQ9SYB9g2XiBNkqF
	 s4m8AZZFFuyR7y3PFEI2tJDonC6PGF7wgcyEN6lxeW1no/pp6/1flgNkySwQ+ar7pDA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798250035;
	bh=B/ONvKuWk/0JaALf97Obo0ju4Tf7pM23pIAUnPupXY4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xkym/kU8qUZ1enVH9KknzVIo7acBN0Gcaae80aTgMGt9IvR8xyXuY6lAQuPxtplmd
	 w8iU4EkaCa1/77b+oA+1UkKvzL/+vxK5lcuDAqIqPxTM1sXporCLSnwwsNqSW8RwlI
	 yCq6i7PPe1yYG5t20DlUrcUhM21P7KtvWyUcTw/RAlM6M7usEW3ENMFlIRBExaIibO
	 8JLfuRMvDRzkmESOuvX5WyhdZSHRE/Q5FkWuXG+QiCOge7DINuX6osRwbGlgcl9hmp
	 /KZJBMHTEeSPOFv+xG0s/7ybV/YP2m14SD8jhZQEEx+H4XUXrX030q8ffJ3wjq6F8p
	 06d0E5E8Yol4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4826E60787;
	Sat, 26 Dec 2026 01:53:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id AE39D345
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 01:53:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9400580D86
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 01:53:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id INr21Ec9iwcA for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 01:53:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C254680D66
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=136.143.169.110
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=136.143.169.110;
 helo=sender-pp-f110.zoho.eu; envelope-from=iav@iav.lv; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256
 header.s=zoho header.b=UKx+Bmn7
Received: from sender-pp-f110.zoho.eu (sender-pp-f110.zoho.eu
 [136.143.169.110])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C254680D66
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 01:53:49 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=UKx+Bmn7cBQTauTOktFMN7WPAn6skz46oGCDjQ+5ZKly+mAbsR0ZC1Quo02eVaDs5K0NdHOxSK+uh+u2eSZRvsfOIQqcJn7KE4cwi1LMimGFGmwCh2G9m8nbIMNZt6Sbt8LzeMdbhNJBtb9ROzuvOJjUv1dRV3AMkh6nWuq0lE8=;
 c=relaxed/relaxed; s=zoho; d=iav.lv; v=1;
 bh=B/ONvKuWk/0JaALf97Obo0ju4Tf7pM23pIAUnPupXY4=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1798250024142931.6267362456279;
 Sat, 26 Dec 2026 02:53:44 +0100 (CET)
Date: Sat, 26 Dec 2026 03:53:43 +0200
From: Igor Velkov <iav@iav.lv>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Jerome Forissier <jerome.forissier@arm.com>,
 u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>,
 Igor Velkov <iav@iav.lv>, Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: Re: [PATCH 0/5] net: lwip: report network boot progress and timing
Message-ID: <20261226-034921-re-aa97eb07@iav.lv>
In-Reply-To: <20261225-submit-lwip-boot-progress-v1-v1-0-3dc5360e24a4@gmail.com>
References: <20261225-submit-lwip-boot-progress-v1-v1-0-3dc5360e24a4@gmail.com>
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 17:31 -0700, James Hilliard wrote:
> Let each lwIP command report its own result once, even if it retries
> or calls another protocol to fetch the file. A successful address-only
> request still reports that no image was loaded.

Tested patches 1-4 on ODROID-HC4 with a show_boot_progress() that prints
each mark: address-only dhcp, tftpboot, wget and wget -d gz/zstd, also
with a missing, truncated or empty file and with autostart. Each command
reports its result once; wget -o reports none, as patch 3 says.

Tested-by: Igor Velkov <iav@iav.lv> # ODROID-HC4

Igor
