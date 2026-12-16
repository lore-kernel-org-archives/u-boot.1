Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B6D606A31F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 09:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=l88j9K4E;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=CXqMtg3V
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F349040D7F;
	Wed, 16 Dec 2026 09:21:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GQLxT8CgdVL2; Wed, 16 Dec 2026 09:21:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 44F8340E05
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797412874;
	b=cTFHNXqLTpUUot84RV22MKNLiaxd7COZ8YS2gyLAxQ1C98uRSBkdujApIV2WqgrFsXrR
	 bOdqIUrrIZBPW+JJ1FVjRPj2o7a6G0jEXA0MwFqqF1lR/EERLtQIgmJvTikeNeeHjGP8Y
	 QLVM86dsEpe8dysWH50PrRL2KijQwIsYHUbJDdx8hagXrEroKknXwdbv3o+jReYQMAH+e
	 eNqezG6ottlw0ZXmHRtcLrnURpvEzGK92ru84LfEw0rI4Tck8ayMJtLmQYlRxHjqLPJFm
	 Ed9RT0FASECO9AtmcBGYvs7kafeTqqVU6qqrLILwn3qLgTo1qDdErkKfqbhuaYn4ewg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797412874;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 Content-Language:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=YTgnCPPArwIGPCkn3OBB65LnGFG9CPWTEsrX6j3pv/A=;
	b=pTQowzGLDCGfRRlpX94DSvSuDoSE6AJV+0Bwv/HlQugTjRZ4MzrDWMtBXV+EhuTQ9dkz
	 J+3QQZzbOMPsSRQkWpUbJOdWadpwtTbksdBd99BKFaLltA3jXACmlmgC4y5s0ytCU+BuF
	 4fcilJ03gtveUgTgT3Ezaqc5+XUfXH1HhttilAvHtT/xaJoLAlUfPnxKKeu+m5LT/e/ks
	 k5VPGWZfR0MRB8X/XzKESFpYMCKe5K574HBiFtSzMB7200nLfcGCFgxk7zmIdyrgN2ElR
	 zeNx4bd67MgAio7YRZvw0wi25yrphgAJWSgQC3B3OUrs/n4s/fDyUqmOgix8netwCEw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797412874;
	bh=YTgnCPPArwIGPCkn3OBB65LnGFG9CPWTEsrX6j3pv/A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=l88j9K4E/0EhkHVKri11K7z0PP7Pvd5my1bLlk4xZLQR6KR6qgrsnufFjPPLXpQ+k
	 Y/5EhddZoReIjcPFf9tu93n7mbS1CRcxMQ7eupn2vwSknqj24yta/y9cmU7z0a7hOb
	 jAFSwfelrHpqwhJaGxH8+RRdjCeK7S1jrdz70iQlgJr35tduPJlrniRVygj6ymrxS+
	 5GYqKbQ8tkd+ftFMasz9XrBPhrO+8OtXsCne0ROLn7kYwb9ZgNRvJ+aFHUxGNwr9rb
	 b5MvUNkCfng0VTSbLlreOWO94Yg0AzNlR3ruL41bOpEDde/7j0NmxqLHn5jsfOjgme
	 M2cV9qtgY4/GQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 44F8340E05;
	Wed, 16 Dec 2026 09:21:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 33875111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:21:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 318C360B18
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:21:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0D42LdFvykW0 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:21:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 56D0060AFB
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2a00:f820:417:0:178:251:229:89"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:f820:417:0:178:251:229:89; helo=mx.nabladev.com;
 envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com
 header.a=rsa-sha256 header.s=dkim header.b=CXqMtg3V
Received: from mx.nabladev.com (mx.nabladev.com
 [IPv6:2a00:f820:417:0:178:251:229:89])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 56D0060AFB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:21:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6EE0A102051; Wed, 16 Dec 2026 10:21:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1797412865;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=YTgnCPPArwIGPCkn3OBB65LnGFG9CPWTEsrX6j3pv/A=;
 b=CXqMtg3Vyd/88hXokf1cLRbgMOMxDV/AOe6TcI3Sl3nGy3Qtc90w4absVAHsqFhKVWDOwf
 BpDYG3ncYUbeA/3YawxoKNMx9rBluKlD4UrIBCHf1xyR+jxYnFFMT/q6wtPv64Li4xem9k
 EjZyFaTpnVyY/uauBaly6PgTXrUxuceqqBQlPctmCJJdI9S6RdUD5ZJU8APibcyUnqprAA
 SKvNFKHHfs8GDecsOdPY2ssvm9UWKinx+O8Z9xtDZsLfRPPK4VZBRN0nNGBkU2OWhrHd7P
 t/fYV/o6Gjw3g54DqJ3X68HAaCl01VLFaAqgvvpeISVrNCH8NKaqIIkb5msG4w==
Message-ID: <75eeef7c-68b6-6803-afab-5a60a7819ec3@nabladev.com>
Date: Wed, 16 Dec 2026 10:21:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Subject: Re: [PATCH v4 08/13] xpl: Pass the make jobserver to the xPL link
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
 Simon Glass <sjg@chromium.org>, Bradley Morgan <brads@mainlining.org>
References: <20261119133310.22732-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-9-pepe.schlehofer@gmail.com>
From: Heiko Schocher <hs@nabladev.com>
In-Reply-To: <20261216083508.51959-9-pepe.schlehofer@gmail.com>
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
> With LTO, SPL, TPL and VPL are linked through the compiler driver, and
> GCC's lto-wrapper runs code generation through make. The link recipe
> is not marked recursive, so make does not pass its jobserver to that
> command.
> 
> With Debian's GCC 12.2 and make 4.3 in a Debian bookworm container, the
> SPL link of turris_1x_sdcard, which the next patch switches to LTO,
> therefore fails at -j8:
> 
>    make[3]: *** write jobserver: Bad file descriptor.  Stop.
>    lto-wrapper: fatal error: make returned 2 exit status
> 
> Prefix the recipe with '+', as the top-level U-Boot link rule does.
> 
> Tested with Debian's GCC 12.2, where the link now succeeds, and GCC
> 14.2, where '+' does not change the images of three mpc85xx LTO
> builds.
> 
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> Reviewed-by: Bradley Morgan <brads@mainlining.org>
> Cc: Tom Rini <trini@konsulko.com>
> Cc: Simon Glass <sjg@chromium.org>
> Cc: Marek Behún <kabel@kernel.org>
> ---
> (no changes since v3)
> 
> Changes in v3:
> - name the container in which the link fails
> 
> Changes in v2:
> - shorter commit message
> 
> With Debian's GCC 14.2.0-19, the link also succeeds without '+' at
> -j8. The LTO images of turris_1x_sdcard, P1020RDB-PC_NAND and
> T2080RDB_NAND are identical with and without it.
> 
> The GCC 12.2 failure was seen with the bookworm container emulated on
> an arm64 host, for v2, v3 and v4. On a native amd64 GitHub Actions
> runner, the same build linked without the '+'.
> ---
>   scripts/Makefile.xpl | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Heiko Schocher <hs@nabladev.com>

bye,
Heiko
-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
