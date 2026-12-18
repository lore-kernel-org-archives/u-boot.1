Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C28606A339
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 16:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=y6Fjxm30;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TngaCoAH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B308840D11;
	Fri, 18 Dec 2026 16:53:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YTFDSB99RYr3; Fri, 18 Dec 2026 16:53:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C246C40CDE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797612836;
	b=Mh29JbC1310RSMo8qZFRZyQVguGcb5vKmkQwSKsXbdJO14cqI1msMwdMDMZF8tBHyI3C
	 sZtEztjnDZcWS9B/UpLWBRrc1X4bA7IVfH3fxgeJUc0sW/Jpsz96lF+4CcjamwbEejSVr
	 GVCwwjFWEgkOl7gUaX2MAxq21HR+oq9E0R7NT+rcRLTKiqbC/61DtVzLP3HgBL9Gosgxk
	 FDX/GTf8Y4I+y6uuaM5KRmt6ikTJmK0qvm77IDN2kWPOOJ+D2n36eSJzUoZSDnh5h2FjG
	 10yEZYquKW7BS7vY52IfTnrUX+zBgqAP8eQPQ3npJS/R5Ibv9jmy4RW8K0xbSvZC7Zg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797612836;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 Date:From:To:CC:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=qI7ArLt97dZF9L7HVt27dQp7Jfc1dVTPHSSe69eIb2k=;
	b=hlnjP9OlMmbB5+DnxdjPn+/oV2+Tfd4Ohcp+kNsReGBWuwgdbjtCyFN43RVA654LUZ6s
	 SQtcCP3PUpgUOG+SAdvNN7gcLT3ndjfRRz4eUh92QIe6Qy2vNQ5SLXLJRfAQlieGRFeml
	 vn6YJRTvTZ/ep/bQ3pSfZI6wbtAGowykdQaSJIdMO+FXqTJ8fS8p131nHDzulDjV92Wgb
	 Cw0cU9oR2SXvUY0Mj1UyfhaqqcZpPJxrN0vnYIfOxuFI3sO5jFsFdxwfA99K0zCGfANIs
	 NCK5AvqjkW+QVTLJpkGygF6tlyvoxnWTygDBAB4TMD0uXMXDtb1cgIv2zRusfJ80cEw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TngaCoAH;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797612836;
	bh=qI7ArLt97dZF9L7HVt27dQp7Jfc1dVTPHSSe69eIb2k=;
	h=Date:From:To:CC:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=y6Fjxm303g1GpPWA2GPpl6kmQk0gYnMKtPDeJzpK6vS1mKnzddGFbJy+Qodml23Bf
	 LKm/oFPt8s4NQBtz3vyI3ODhBqtAWn0KZwXguSToOBYibDiBRlTU+XqB7TCrOuAdN2
	 xaMZXwps/XfXoLD8kU8hfwceVX2rALILLJWQnCeAdH6OPWW1pwewKjCOUUZIoAqffx
	 cqaDB+l/nwE5cM+LczHdG0r1fBnlLKRoXwBHbImlm13DCs1Te25lI5NOOhxjCid9SX
	 Gux+tSIPK4bA2uzuUydyxJ/7XKJopLA5AF0Tjqj2umyTAB5QKeVA8Udwab6wz1EvNR
	 6QZ9On34w9N8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C246C40CDE;
	Fri, 18 Dec 2026 16:53:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id AE1FA169
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:53:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9F3FB40CDE
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:53:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jkIMuoWv3S7V for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 16:53:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 10F6140CC9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:203:375::bc"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:203:375::bc; helo=mta1.migadu.com;
 envelope-from=bradley.morgan@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=TngaCoAH
Received: from mta1.migadu.com (out-188.mta1.migadu.com
 [IPv6:2001:41d0:203:375::bc])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 10F6140CC9
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:53:51 +0000 (UTC)
X-Envelope-To: u-boot@lists.u-boot-project.org
DKIM-Signature: a=rsa-sha256; bh=fnWnQAvwTf/BO6cvfEJICvqpMB9evcfBbG8c3VKhvys=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797612829; v=1; x=1798217629;
 b=TngaCoAHr+jyFPc2qJYYzOW6SzBPxsdh6BDQh9WgvPGLHEADGcwSbb5+FP4/zf0ApvAM4Wb3
 iEOCa95rE9T/0WvD0De8o5e42m4A5cR7jkBOA4ZE+Kjh0m7dvYM2si5YYL8w20LMxVKCht/eDR+
 mXPZ5MS9b+eI1PSgmMzNWg0c=
X-Envelope-To: u-boot@lists.u-boot-project.org
Received: by smtp.migadu.com with ESMTPS id e40812b2948cf09c;
 Fri, 18 Dec 2026 16:53:49 +0000
X-Mizu-Trace-ID: e40812b2948cf09c
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 16:53:45 +0000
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
Message-ID: <3016B7EE-42DC-444F-AB2E-96566FC60B3E@linux.dev>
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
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


not complaining, but I have a question, HOW did I get CCed?

Again, I don't mind being CCed, I'll review this soon. But how did I get
CCed to env? Like Huh?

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
