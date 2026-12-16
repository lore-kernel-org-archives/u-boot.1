Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A17606A31F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 09:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DFmGZ5Mp;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=bjCzgdRh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 012EA40DB8;
	Wed, 16 Dec 2026 09:19:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nyzeh8nPpiG2; Wed, 16 Dec 2026 09:19:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4873E40D34
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797412751;
	b=fq0i8ig4rGbbwkgzTh8kxMhbkfGG6aRdJ/PgX6e4QRDdp14RzNNrzz5try+MoFLkury+
	 94IlzVmO6GDYzb/dYLTocArf8o+NRXjQ+miyOfEEAXBYZPO2uwebeJ7EstLaAgEhT1j8/
	 UTanAKyrE6MdudIvSysMfcxzxczcEJPszCcy9lkAaoaHWcbWB+erjLs9cFLC2QqMVS3pC
	 RPqGnacSqYKGuIU/MBdtRdbjOIXFlkabE78MRWhSfcyJ3XwXChTeRHD6URZvA4OROlABG
	 iibzsAzkMZcJKS6PMAI/QW8VaUexfq3ZbENp9iBakQZ41kqE/FOcEgMSaD06K5avw5w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797412751;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 Content-Language:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=s7t9hmS5u7q3omk1esKVep9P/cNzid9Dd5H68N72jfA=;
	b=b3CT6eF+btnpaparByAPx50hw9NRw+ypO06PXj9jOPSv2bHrdkie85/0df9mB2F316iO
	 LlbNQkHqTYLRB1W0h/ApP2yYqWcKw69LML9inGET2ukToMEWNTGgOlIvmmtzvsnF4OYBi
	 AVvLy9I+JEliK9KSQzL6feOhOmGKCrRwVcK67V6FExyJBGb2LXUDoXWod12Qr+DM9ODeb
	 RLQfvMNGuBQxbtFzryu1qN9dmbzB8uKDgTIc1/0BGJy43dbA0w2OOOwzHsBdhabkKtVMk
	 My//xg85BounjUEOScEdoingWAbGBR1fWYcJqB0+LnjIisryxDV9QuFVcTeQSlTMvPQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797412751;
	bh=s7t9hmS5u7q3omk1esKVep9P/cNzid9Dd5H68N72jfA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DFmGZ5Mp9Mys4FAPU+gF98/k6K+IPrrmjO6pWVYVzmzVV/xXetYy9wlTKGUGtIoZO
	 fwGon/u4uJNAHaGD/h4Gb4E1KNoY14BAM6SelgSdp8JhoUDEjLSLrkojotzTIqpkic
	 nxeyqccmwGOaZi05r/dloQHk9TSHiZ9xcLh8KU1Y/p87znCCTMRIZI8GF8CCeJ5MZh
	 uprrv2mqeQ33gqFvQXHfXY6TAXwYpb8JUghMAovnnNxV93qcbG3K+Q2R2uZMoKAyyQ
	 uPGjlF0WKOk84j+/qeVxSc4hCx63DLez8XaHXtqWGQgD+3jS7JWN7ctxaw9vk2GpXK
	 xk4kn5No7QKww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4873E40D34;
	Wed, 16 Dec 2026 09:19:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 62161364
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:19:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5FC6C60AFB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:19:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wA4YMVOXyocS for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:19:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8EA0A60898
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=178.251.229.89
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=178.251.229.89;
 helo=mx.nabladev.com; envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com
 header.a=rsa-sha256 header.s=dkim header.b=bjCzgdRh
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8EA0A60898
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:19:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id ECF83103858; Wed, 16 Dec 2026 10:18:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1797412742;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=s7t9hmS5u7q3omk1esKVep9P/cNzid9Dd5H68N72jfA=;
 b=bjCzgdRhcaTfaAt0eZnlItwLFVOhYXA2FN+NK596ZyAhvx1qrZwfjW9VZtQzhwySgjJwf2
 vsPoMPDyhINhkjIXvekOrafIhgAywLQDyFI2z7jb+n/wSr33NGiJ+mwfXt41gRmCWPALmC
 2tz3TT/GPzg1aoo5gAXyBNJ5RN1Jm7ozcD81dA66zseereu3W946dKb7Vn3Qmzf7MTHrex
 udnzdaQnc0RG5aOLVaFqLMUSnSuv/VkUSeJq9JWLgTiQwvi9ha7eZGKZ5J1OgxmxPEYCzm
 cuwi09ce+0MmBbhO7LtoP3iYWiACk91v/W6h6/DOzMImKlvI0EaE+E8IH3uiRQ==
Message-ID: <056d5fbd-0596-fc16-980f-e916f7caeaaa@nabladev.com>
Date: Wed, 16 Dec 2026 10:18:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Subject: Re: [PATCH v4 06/13] powerpc: Drop -ffunction-sections and
 -fdata-sections with LTO
Content-Language: en-US
To: Josef Schlehofer <pepe.schlehofer@gmail.com>,
 u-boot@lists.u-boot-project.org, Bradley Morgan <bradley.morgan@linux.dev>
Cc: Tom Rini <trini@konsulko.com>, =?UTF-8?Q?Marek_Beh=c3=ban?=
 <kabel@kernel.org>, =?UTF-8?Q?Marek_Moj=c3=adk?= <marek.mojik@nic.cz>,
 Peng Fan <peng.fan@nxp.com>, Priyanka Jain <priyanka.jain@nxp.com>,
 Qiang Zhao <qiang.zhao@nxp.com>, Shengzhou Liu <Shengzhou.Liu@nxp.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Mario Six <mario.six@gdsys.cc>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Holger Brunck <holger.brunck@hitachienergy.com>,
 Simon Glass <sjg@chromium.org>
References: <20261119133310.22732-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-7-pepe.schlehofer@gmail.com>
From: Heiko Schocher <hs@nabladev.com>
In-Reply-To: <20261216083508.51959-7-pepe.schlehofer@gmail.com>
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Josef,

On 16.12.26 09:35, Josef Schlehofer wrote:
> When LTO is enabled, omit -ffunction-sections and -fdata-sections, as
> 32-bit ARM does. This affects U-Boot proper only, as
> scripts/Makefile.xpl adds both flags for xPL builds anyway.
> 
> Keep --gc-sections, as ARM does. It drops the .eh_frame sections, which
> the linker scripts do not place.
> 
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> Cc: Bradley Morgan <bradley.morgan@linux.dev>
> Cc: Tom Rini <trini@konsulko.com>
> Cc: Marek Behún <kabel@kernel.org>
> ---
> (no changes since v3)
> 
> Changes in v3:
> - compare with 32-bit ARM, as ARM64 keeps both flags with LTO
> - drop the sentence and the note on "Makefile: Set LTO_ENABLE before
>    including config.mk", which is in next now
> 
> Changes in v2:
> - new patch
> 
> With Debian's GCC 14.2, U-Boot proper of the 56 mpc85xx LTO builds
> changes by -5177 to +5632 bytes of text and data. 54 of them shrink,
> qemu-ppce500 and turris_1x_nor grow. SPL/TPL sizes and builds without
> LTO are unchanged.
> 
> turris_1x_nor grows only because its code now ends past a 4 KiB
> boundary and the page-aligned __secondary_start_page in release.S
> moves up by 4 KiB. Without that padding, it would shrink by 82 bytes.
> ---
>   arch/powerpc/config.mk | 8 ++++++--
>   1 file changed, 6 insertions(+), 2 deletions(-)

Reviewed-by: Heiko Schocher <hs@nabladev.com>

bye,
Heiko
-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
