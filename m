Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0949606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 18:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=if/5j1QA;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gHnfdU5J
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6EC0B606F1;
	Fri, 18 Dec 2026 18:44:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MVuqByYCsrwS; Fri, 18 Dec 2026 18:44:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C04ED606C6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797619458;
	b=Wel9RpFm0py6uOuZm6A/fE9l9SOignrg115Y4fCWhad5ydoQjsbFqezfj8JpKeq0J0nk
	 tFbVDpVLg5HQ62wyhLaBKcQ+k8z/dObxzNS5FOIrusvze/eEpi5bdthjmOd22WytCoGCj
	 7Q7Y8usd47wpK4hC44EaMHkAjVVHM8YS5aOuek8IQpsPZ6YQ/bBPhxTGpFKrPdTl/gWIp
	 /hX0mtKSoEY7hCzzNjJd85ofL5DV2qXu5y1fa2VMbRRKeJfDpF2tvtPL3dHanSw1tLrQM
	 eUIo/24PpnQNKds2vIZyQKk+mH+VKUyqk+oilSdy3YRHtCVV+JScHG5vKT48a6jKGtg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797619458;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 Date:From:To:CC:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=RR3/jjHQpflFVbymFwo6SQsbvj6s9ydda/EE8oVpmpo=;
	b=WnBIEOU5IL6tlS8ArK+luwjaWlPdhJDIjEkHCWoaLWG/abjf8we/TC1SLyZ9KVneNonF
	 jb9lziz6NV5Szgz35XpI4WU3t2XfptPi4vgpkgSuUXbm5kF2Lfom9KLAJTt6sRrj8YsdJ
	 ++mMK9pzyYoOBQ4qSosZz5Zi6G86tEderw7vONVgp+LvMMTW8cHo1HNxOmHCHOGYQb2Iz
	 TmjKoLf2ns5VpyMiG5wdyIqRU2liRKG7+t8v8CLhiBqKW5DzW6RN6TITO9s1I1lvpmhTb
	 TcRE9+ppZkM87QoT6lXzeFhD/ECyWS9dMQNE4a/lCYwW8+pgFOcWvwGiqerx4bc1t4g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797619458;
	bh=RR3/jjHQpflFVbymFwo6SQsbvj6s9ydda/EE8oVpmpo=;
	h=Date:From:To:CC:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=if/5j1QAF0G3mgpJJUld8doZWAvbvO6ff9NNb+gHX2KFv7To5ZWvsjCi3Dr9UzqsL
	 G2yAv10TjeGttXmFc278mpMVkvz2IaGMIkG1YJzJuEpFTHCX+2G/bKoHdVYwjjYjgz
	 hJn1a1kneqUXMRRSCskGGn15Pl0aUn1bvVmMEmWCYfs3RxQNlLl7/CE3Lz2xjHXOKc
	 fTuhot9Gcx7dlzqFOMUkBSu1zpIhAJwipH8SDJRJ8fwGB0wnCRtotLlYzXP1DBgoBs
	 X5j+5u66WVRFAtMgzdA1BlvzAgGiSWed3KtKm7Ow82fV8HJitFmY0EZbnOErvvvrOb
	 c5LIBx7Ll83QQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C04ED606C6;
	Fri, 18 Dec 2026 18:44:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A04219DF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:44:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9CFDD40124
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:44:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QzgUSwdh7D2r for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 18:44:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F0B2440097
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:203:375::81"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:203:375::81; helo=mta1.migadu.com;
 envelope-from=bradley.morgan@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=gHnfdU5J
Received: from mta1.migadu.com (out-129.mta1.migadu.com
 [IPv6:2001:41d0:203:375::81])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F0B2440097
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:44:14 +0000 (UTC)
X-Envelope-To: u-boot@lists.u-boot-project.org
DKIM-Signature: a=rsa-sha256; bh=skORf8drr489fKfOq37DLWNuzBN24vhfTN7WrA0H44A=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797619452; v=1; x=1798224252;
 b=gHnfdU5JKrUc09ucsnPChPtaY6X2Qhw4yyRDpmUoEvEV4WWEl7m4hq5jXq8pD4crMWOfFppD
 nKyb2ljn+Wf04O0C24493WlGB5TYHZHLBrK5XtWm9bc0eQJNvdQ4jwZ6kw8eIcYOu0ETOK8vIqB
 7NKNtNdLbZwSMMBafRmpe3UQ=
X-Envelope-To: u-boot@lists.u-boot-project.org
Received: by smtp.migadu.com with ESMTPS id 7cf312e08a39e03b;
 Fri, 18 Dec 2026 18:44:12 +0000
X-Mizu-Trace-ID: 7cf312e08a39e03b
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 18:44:08 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: =?ISO-8859-1?Q?Cl=E9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 u-boot@lists.u-boot-project.org
CC: Tom Rini <trini@konsulko.com>, James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>,
 Johan Jonker <jbx6244@gmail.com>, Weijie Gao <weijie.gao@mediatek.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Fiona Klute <fiona.klute@gmx.de>
Subject: Re: [PATCH v4 0/8] env: flash: Add env erase
In-Reply-To: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
Message-ID: <66E5322B-4E5C-460C-BBC6-557BD00B22CA@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 18 December 2026 09:47:47 GMT, "Clément Le Goffic"
<clegoffic@baylibre.com> wrote:
>Add the missing erase operation to the flash environment driver.
>
>CMD_ERASEENV comes only with an environment driver that can erase.
>The flash driver shares the sector erase and write with save and erase.
>env_flash_load() no longer marks an erased copy active (it was before).
>
>Patches 2 and 3 let the shared code test pointers instead of adding #ifdef
>CONFIG_ENV_ADDR_REDUND blocks, which checkpatch.pl warns about:
>
>  WARNING: Use 'if (IS_ENABLED(CONFIG...))' instead of '#if or #ifdef' where possible
>
>Tested on the Ironhide board.
>An LLM was used to review the patches and set up the tests.
>
>checkpatch.pl warns about long lines in patch 8/8, a boot log kept as
>U-Boot prints it.

Series:

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>

Nothing bad can happen from this, right?

>
>---
>Changes in v4:
>- Split from v3 as Marek asked :
>  The R-Car config patch and the RPC PHYCNT HS bit fix are now two other series.
>- Link to v3: https://patch.msgid.link/20261216-clegoffic-env-flash-erase-v3-0-50fb07d4d3f4@baylibre.com
>
>Changes in v3:
>- Rebase on next
>- Link to v2: https://patch.msgid.link/20261125-clegoffic-env-flash-erase-v2-0-8d31a33a54d2@baylibre.com
>
>Changes in v2:
>- New patch: only offer CMD_ERASEENV with an env driver that can erase
>- New patch: define env_ptr in every build
>- New patch: define the redundant copy pointer in every build
>- New patch: factor out the flash sector erase and write
>- New patch: factor out the flag update of env_flash_load()
>- New patch: drop end_addr and end_addr_new
>- New patch: only mark a valid copy active in env_flash_load()
>- Rework the flash erase operation on top of env_flash_rewrite_sect()
>  and select ENV_SUPPORTS_ERASE with CMD_FLASH
>- Drop the redundant copy and partial sector details from the erase
>  commit message
>- Drop the Assisted-by trailers
>- Rebase on v2027.01-rc3
>- Link to v1: https://patch.msgid.link/20261026-clegoffic-env-flash-erase-v1-0-18777abd1bde@baylibre.com
>
>---
>Clément Le Goffic (8):
>      env: Kconfig: Only offer CMD_ERASEENV with an env driver that can erase
>      env: flash: Define env_ptr in every build
>      env: flash: Define the redundant copy pointer in every build
>      env: flash: Factor out the sector erase and write
>      env: flash: Add an erase operation
>      env: flash: Factor out the flag update of env_flash_load()
>      env: flash: Drop end_addr and end_addr_new
>      env: flash: Only mark a valid copy active in env_flash_load()
>
> cmd/Kconfig |   1 +
> env/Kconfig |  13 +++
> env/flash.c | 319
> ++++++++++++++++++++++++++++--------------------------------
> 3 files changed, 165 insertions(+), 168 deletions(-)
>---
>base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
>change-id: 20261026-clegoffic-env-flash-erase-46d8326ae6c6
>
>Best regards,
>--  
>Clément Le Goffic <clegoffic@baylibre.com>
>
>


--- Thanks!
