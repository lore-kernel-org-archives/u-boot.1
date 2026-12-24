Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D467A606A333
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 00:45:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=blFdjYVM;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=H1Jj/tFh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 413E740C99;
	Thu, 24 Dec 2026 00:45:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sfeDE6_zf-jm; Thu, 24 Dec 2026 00:45:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3B50640C70
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798073117;
	b=E3Cv2s+MG83R4g0P2ihuk10huCf3gsTjXDTsWvRpUWZPzgdenVGIPGp7wCnLAQ3V4tqe
	 bmLWXK6U/+x/pip0WSShr6ygAwpSF6wQ6BQPTvmucm/VnxX1YgL2iZiQUrG0KF+qolkEV
	 JPIygyBNw19QPrmMWDssUfzR3Sx/O7mC8G7NoNvTvigmDfArrcvIt8g8GZLF71N/qU6Oc
	 PVR5Grjz3BQwZkGqEAka15yqEp4PKuQCizANaGRZo4RJFLFyhOoSA7gDYJyTkDmnOuca+
	 5HujAcC9r+z4Xg7Zg9+z44oHiocSMoC3BJBNC6CFPl2t5Q3IfJznJgFN0+Jg93PyHVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798073117;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XC9YmigQ59BEp+2lX8pngIO2jAD/QkcK0uUDXg4zajw=;
	b=Giw0r9OfX9nN8dWB6jF61QeF+Opa33cPzNj5MW2lKD+bmcfYYVvjRvvo5FUcGvBwUWRu
	 2bOmPVSFSeQuUPX8HumtLtar/OsTuQM8+v8C5YAtBOvKnT49+1SKGp6PCM0NNCdAHikrD
	 D0EZgyfUB+NAFgHAhLzgxnDekfzJO1FsgEBYEeFAOjYJIeszRwuXNgcYaZJvpsf59tdIQ
	 rVDcxYOfQIVJ76tpjzaaq3ECWx/QpBxB+hwa4Pef9mcLidV7BAn3GZ2a9Gc6mrPfVWkMC
	 knmKaHNSXKleP+i9ojaCsF+F2bFZDuEqN4wdBLS1V29EHqG7jNgx2ISoeRAUcA3Tahg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798073117;
	bh=XC9YmigQ59BEp+2lX8pngIO2jAD/QkcK0uUDXg4zajw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=blFdjYVM44McwGuo9s+XwEsbdj/gib/V+WGIET0pUxIvnPyvIMmWAMmpmMO0Gm304
	 8Q9aqzet9jfIAjd6DW1NzBwgfKTDbCReA2maHUZsEWLcr2wR5DSKUAhTfdMmbgj54s
	 Cx3wK9L8MLt6c/SnIWgg4VjWEVmD1yyisbYMmyWV3YyJMF/4Jx9vcOO4zikAl3DEpV
	 s15pbh10HTDqNsurAekKyvmkO5l6cztcmnnbF96ADWUMiYecK81wRDHVB/5Jh6YcKo
	 oJ6XVCA7iG46CbnzAO5ecHLACBYpJQZkmrvBzo+0FuUtw1PZlL6GxGenX32JGFnZ+k
	 XnbeMd4xL6v0w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3B50640C70;
	Thu, 24 Dec 2026 00:45:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1E55822D
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 00:45:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 102CC60B59
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 00:45:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ni53mzKsvlgS for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 00:45:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DC174608F0
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=136.143.169.112
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=136.143.169.112;
 helo=sender-pp-f112.zoho.eu; envelope-from=iav@iav.lv; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256
 header.s=zoho header.b=H1Jj/tFh
Received: from sender-pp-f112.zoho.eu (sender-pp-f112.zoho.eu
 [136.143.169.112])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DC174608F0
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 00:45:13 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=H1Jj/tFhYmqXNARmrAeSewOmUKP5S+ibcFvF+TwEISFSZxQW1KTD/6m5moJb2VVocugKpyQuReM5yBI0mY7x2P1tPM5rXaGhZBiAIKtUUt7GKHFs2oHiYULqTs4AHmPSqkdcoQjszDbWz6um5r4pGUMS3ktlyviXttwbpIW22Sc=;
 c=relaxed/relaxed; s=zoho; d=iav.lv; v=1;
 bh=XC9YmigQ59BEp+2lX8pngIO2jAD/QkcK0uUDXg4zajw=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1798073101246854.349224465345;
 Thu, 24 Dec 2026 01:45:01 +0100 (CET)
Date: Thu, 24 Dec 2026 02:44:59 +0200
From: Igor Velkov <iav@iav.lv>
To: Shi Liang <dolphine1209@gmail.com>
Cc: u-boot@lists.u-boot-project.org, trini@konsulko.com,
 quic_varada@quicinc.com, iav@iav.lv
Subject: Re: [PATCH v2] cmd: blk: fix silent LBA truncation on 32-bit platforms
Message-ID: <20261224-024118-re-08f2a94d@iav.lv>
In-Reply-To: <20261214035058.343102-1-dolphine1209@gmail.com>
References: <20261214035058.343102-1-dolphine1209@gmail.com>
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

On Sun, Dec 13, 2026 at 22:50 -0500, Shi Liang wrote:
> Use hextoull() for read, write and erase to preserve the full
> 64-bit LBA regardless of the native word size.

Tested on Helios4 (Armada 388, 32-bit) with a 6 TB SATA disk and
CONFIG_SYS_64BIT_LBA=y: "scsi read" and "scsi write" at LBA 0x100200000
reach that sector. The write also needs the series "scsi: fix access
above 2^32 blocks" [1]. "scsi erase" was not tested.

[1] https://lore.kernel.org/r/20261223-scsi-above-2tib-v1-0-9d4eb81deb03@iav.lv

Tested-by: Igor Velkov <iav@iav.lv> # Helios4

Igor
