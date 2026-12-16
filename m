Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A3A606A32D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 09:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yP+BvF+k;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=jOIVRgML
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A68678208C;
	Wed, 16 Dec 2026 09:00:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9SLQTBQVyYLH; Wed, 16 Dec 2026 09:00:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9CB1A82024
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797411635;
	b=p0qeTpkS/7pCO3jSyS7NMLemJ8bfNJqQp6edS5zRE0epfh395n5NkG9KyN4qMsnuaWV0
	 EsuMPDZL7UEomi3rq6C+815OqhwVBzFx9g1Cl5PuY9Dsu6MiuGUH72DkUoppoMzxt5+4Z
	 fnQ5429Nx1Ihyc9pEd824E2zQFIz6i7uT6UFjbaegffmzrS4WBFHYqGhJ7wCsRK25oBVH
	 EaBAkOPR+ZeOOeTWQuxL8H4PQQ57KRXppCt4bQhzyQtAcQmoPeohEj7CfVywUlFrURpAm
	 swqY8zyHomNZ3jgQenGLDRWoE60Qv15M9WYFQeqz4pmT2sVlSxH790jKW18fGrJVTuA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797411635;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 Content-Language:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=fwiRKW6ItTP2q3PCA7K7scWaYGa6Y/68AyUv6MiWL8M=;
	b=G/p3cULLjEskNRrr7xK9UdM1xv52E2Rh8H8tuZsBFQBvahspCxrsikpxyrJsU9ccOSzV
	 h3nUH48xeWhx64DRx5j6cD5p0PDG8TYtkvZ3RvAa22PX7ZUg3V/HDou5v5m1yb0AG4Q3Q
	 XhlCckHsPnRLpz7LCMbYpB/5qqjRqsro6cU8gNysv8xxYVy9FvoX7IVmn5K/weSoFYinQ
	 DEMfoI3WBAaOxjjlRDMgYsi+EcqIFDGHsSrpwpAskxVlu2/YTohVP65f2PTMN+wk1/cg0
	 zZPYDnPVF9ZPKjs2D1fnsQINd7t0kFImAhKdnAW7GbtXlAGuSrvwI8TBaeXc5XEklQQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797411635;
	bh=fwiRKW6ItTP2q3PCA7K7scWaYGa6Y/68AyUv6MiWL8M=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yP+BvF+kvKzi/jgo6WfbpAp6j8mNCiNgyOTi9rM3u7gGOoyIdr+0y0xzVtHZiongL
	 L7BsuaQNBfZoF95njV9SHdkT2Uly6HgyWI+vjE5qsnflcpUhAo+w23HgLzZ/0EN2j1
	 bReQycF3orr4bFA8oiUdx2oCZV3buDQRldwxPxxIn2jLmJ7a7kAMIk825vsN8giIZ6
	 154aN6RvL1ufHxmj7aESatYFq87gM9TUmWSo0p2w1WZ3CVu8n3aqrxLEpZzPHMYl+X
	 0fLlXGiUuaLIcXWd7QgGcDYLqCvZ2/bXF78Jt97tRXukD/jZdO2X3adDK7y17bDz4S
	 FxbMfFl0odtqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9CB1A82024;
	Wed, 16 Dec 2026 09:00:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1259F4AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:00:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EC37840677
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:00:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 74tZaaZ7hDoN for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:00:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 22EFC4009B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=178.251.229.89
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=178.251.229.89;
 helo=mx.nabladev.com; envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=jOIVRgML
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 22EFC4009B
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:00:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6FB711039B3; Wed, 16 Dec 2026 10:00:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1797411625;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=fwiRKW6ItTP2q3PCA7K7scWaYGa6Y/68AyUv6MiWL8M=;
 b=jOIVRgMLZrvnWm2JZuQe4WPC2ig/NnRGuJpqI6Fi04qTWVLZ9gQ8FflPNzSSymxoaDhv8x
 KZUDfhsJAqhy0Hs9v+jmMX8/4//B9lv5v3CwnxVY/kzio6vaNpaVfv+bt+EpDms7QpPfQx
 ACrHA+DAmskxIr43h9hTSEz9E8CABpUyFG6PyVpBygnwGX6Fyz/xnjMTsT2dBaukHa9dpp
 GBWIva9mkyt+o4BPahztQ9VgdetGUSlj5WWM9jcnjaCssBWMvSQSteOjkaHDEKafesXRGI
 ZiErBX8B6mvLZZbGmmZjveX11fYRtu5Pb6v7Qs+mnVgPHxJ81GZfZRlSohiUWw==
Message-ID: <8f06e64b-e9a3-9a8b-3711-1cd62d5d32d8@nabladev.com>
Date: Wed, 16 Dec 2026 10:00:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Subject: Re: [PATCH v4 01/13] board: nxp: p1_p2_rdb_pc, p1010rdb: Drop unused
 SPL gd copy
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
 <20261216083508.51959-2-pepe.schlehofer@gmail.com>
From: Heiko Schocher <hs@nabladev.com>
In-Reply-To: <20261216083508.51959-2-pepe.schlehofer@gmail.com>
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
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Josef,

On 16.12.26 09:34, Josef Schlehofer wrote:
> The SPL board_init_r() of these boards points its gd parameter, which
> shadows the global gd, at CONFIG_VAL(GD_ADDR), clears that area and
> stores bd, the full malloc flag and, in the NAND TPLs, the location of
> the loaded environment there. The SPL keeps running on the global data
> that cpu_init_early_f() set up in the initial RAM, so nothing reads
> this copy.
> 
> The next patch makes gd LTO safe, and gd can then no longer be the name
> of a parameter. Drop the copy and the stores to it instead of moving
> the global data to CONFIG_VAL(GD_ADDR): on the P1/P2 RDB SD card SPLs
> that address is 4 KiB below the stack top, and the 8 KiB environment
> buffer of env_mmc_load_singular() would overwrite it.
> 
> No functional change: the SPLs and TPLs lose only the stores to the
> copy.
> 
> Tested on CZ.NIC Turris 1.1 (SD boot, with the LTO build of this
> series).
> 
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> Reviewed-by: Marek Mojík <marek.mojik@nic.cz>
> Cc: Priyanka Jain <priyanka.jain@nxp.com>
> Cc: Qiang Zhao <qiang.zhao@nxp.com>
> Cc: Peng Fan <peng.fan@nxp.com>
> Cc: Marek Behún <kabel@kernel.org>
> Cc: Marek Mojík <marek.mojik@nic.cz>
> ---
> (no changes since v1)
> ---
>   board/nxp/p1010rdb/spl.c     | 9 +--------
>   board/nxp/p1_p2_rdb_pc/spl.c | 9 +--------
>   2 files changed, 2 insertions(+), 16 deletions(-)

Reviewed-by: Heiko Schocher <hs@nabladev.com>

bye,
Heiko
-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
