Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F71606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 07:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VXMlEBmL;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mMhPV0RJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CC97C606BE;
	Fri, 11 Dec 2026 07:55:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VdRBRyzX0-a9; Fri, 11 Dec 2026 07:55:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 814A06066C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796975734;
	b=VuVhNRns31FLUUXK6wJ9BtF87TGKHIiYLnDGVl6hm9dG4KQvKMp0hUKtWpqocP9WvYZR
	 Un0uvr23ccgyO55LFoGSYOjUu//QZ+RbqoYWqKL7UQx4U1gXdSr7FoipLiv0XP1NTt5MN
	 ZEU1YWWxAmpPB38JVz2O+BQCG+B6j2rYpTXrnWMmU7leTkOZvWHQ2fRsKOmIfyYsRXKO9
	 6AgIE/tWOHa19dXMLkJYQdp31FcLNlrpF2jAQxHq+jEScebaS2pZhgMJQQ4poZok2Zq6l
	 GWka/LlYHf5fua+k2+XGB3nK6zuhxgwZMlpKaYRFkBEOTgU/BPNf/To7mTVaui7Rh3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796975734;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=2K+sfjxu8Q1qK4C/nucyIVIbWULXkkKJCNXiHp3tYqQ=;
	b=aKQAyxrtMBzcuK87BgDIwICumJmm/JJ9PnOSL1O6HFgXfHeMjPqNBAZh0C+CWqazdflK
	 1Ki78dquN9IvER1TnC5tRIxf9l+eVHc3jJ9QDqoa/gaMim6q02g4xjZ6loBrY/cyZGGji
	 C/rOb4sB0w3oWvaA4Dnb5hwc8DdPFS1jKrmJTIuOf9sOmBWVOPmiHcVLXzu4BpCb96QoG
	 RWufUZ3qLXcJy9etcnauJAQwcllQVuQDVSSUZm89DeqNf56fUdK8cTWqxyqBO7UKKNUUL
	 JLfsrUK/2wf1QTHeu+z1rMiJhXl+lLfvhK7uWXwOmkpIQyz8b4e8ECgi6vGs8DR6eHw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796975734;
	bh=2K+sfjxu8Q1qK4C/nucyIVIbWULXkkKJCNXiHp3tYqQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VXMlEBmLB0wd/MhLCUoH6z9axDJa3KR6Bl/CpXd5z1n1fXuXi0wfkHvdzYyqSpHA+
	 KkPjj/vU613lk7jwb+gbQHJ2Hd76JNMTjPF7zQKF1LoaFOJtkM1UBkAjXB4wSsz3kZ
	 tpCICAe55MZhN/GCCPLYbk1gyR5Se7qUABjMzpPGm1WVDi0fRUKx7sWX9R/swUlxng
	 w9bPtsZQui0zI4c13WBdOCaQCXhS9ibXTEx3jAXPZXF36h9bd+etIrIJ8xqpYTUSQS
	 oqIzWBJRTeMXQJ4vaAOCYkQ6SYLnwNgQjjuVImM/1ZNS6GHsN0yiKS4eNvf4yAqFNK
	 yGmzy2bmLLyRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 814A06066C;
	Fri, 11 Dec 2026 07:55:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9DEC8372
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 07:55:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8369440AFA
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 07:55:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tLi0K2m2n87w for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 07:55:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AD2F240AA4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=richard.genoud@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=mMhPV0RJ
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AD2F240AA4
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 07:55:30 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id E39DEC026F3;
 Fri, 11 Dec 2026 07:55:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0D1EE60223;
 Fri, 11 Dec 2026 07:55:28 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 49E7311ED01B5; Fri, 11 Dec 2026 08:55:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796975727; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=2K+sfjxu8Q1qK4C/nucyIVIbWULXkkKJCNXiHp3tYqQ=;
 b=mMhPV0RJSRd4iMEq6+AVkXe7gxXL0d/FXmCT85lJOn66qr/tW/inxQuvw/6ejpiMnF0Zhm
 MwQNtsii7j0O2XT5QJdmdDWzSuN5eYTjhTqX5xIwo6mMDEtDgri3wvN1DhXgcB57vcOaD6
 3Ogt/oSPI8CqWgCDML9hjbp6USXr5MwiOgIY0Vs1V/dQFBxw19tpfdMp0SPmukGm6/lJ7F
 nHDHbxRk1Iw2lk5yPCpwqp8Jb4jAl2x8tGnY/gwn1jwKFWsuuXGTaM0QGr6T0b+lf0bGKm
 Zi3dYp9fz7wP0DNWqnj8FeI8ahiQWW01o6pCFQ3r8+IlG1LqX679OlA1+bDLmg==
Message-ID: <dfed5f7d-e114-428c-b3d0-36654337fcb7@bootlin.com>
Date: Fri, 11 Dec 2026 08:55:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] fs/squashfs: Fix reading on big-endian systems
To: Josef Schlehofer <pepe.schlehofer@gmail.com>,
 Joao Marcos Costa <joaomarcos.costa@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org
References: <20261209223915.33811-1-pepe.schlehofer@gmail.com>
From: Richard GENOUD <richard.genoud@bootlin.com>
Content-Language: en-US, fr
Organization: Bootlin
In-Reply-To: <20261209223915.33811-1-pepe.schlehofer@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le 09/12/2026 à 23:39, Josef Schlehofer a écrit :
> Richard noticed in the v1 review that the compressed fragment path
> passes the raw fragment size to the decompressor. That is not about
> byte order, so it is now a separate first patch. Patch 2 is the
> big-endian fix from v1 without that line.
> 
> Patch 2 conflicts with patch 2 of the 64-bit division series [1] in
> sqfs_read_nest(). I will rebase whichever of them goes in second.
> Patch 1 applies on top of that series as is.
> 
> Patch 1 was tested on sandbox under valgrind with a crafted image.
> Before, inflate() read past the fragment buffer. After, the load fails
> with an error. Valid images still load. Patch 2 was tested again on
> qemu-ppce500 and qemu_arm as in v1.
> 
> Changes in v2:
> - New patch 1 (Richard)
> - Patch 2: no longer changes the fragment size passed to the decompressor
> - Rebased on v2027.01-rc4
> 
> v1: https://lore.kernel.org/u-boot/20261125095537.37979-1-pepe.schlehofer@gmail.com/
> [1] https://lore.kernel.org/u-boot/20261125124259.95636-1-pepe.schlehofer@gmail.com/
> 
> Josef Schlehofer (2):
>    fs/squashfs: Pass the masked fragment size to the decompressor
>    fs/squashfs: Fix reading on big-endian systems
> 
>   fs/squashfs/sqfs.c            | 53 ++++++++++++++++++++---------------
>   fs/squashfs/sqfs_filesystem.h | 28 +++++++++---------
>   fs/squashfs/sqfs_inode.c      |  2 +-
>   3 files changed, 45 insertions(+), 38 deletions(-)
> 
> 
> base-commit: ddb50d58ee013903c11cb9a8f066cfe0b845b842

On the whole series:
Reviewed-by: Richard Genoud <richard.genoud@bootlin.com>

Thanks!
