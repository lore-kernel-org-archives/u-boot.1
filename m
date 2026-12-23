Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F33C5606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 02:46:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Rm/6JqFU;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=JLO+gJRG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 98E6C80E5C;
	Wed, 23 Dec 2026 02:46:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dAA5FrOIuntQ; Wed, 23 Dec 2026 02:46:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8DF9F80DC7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797993973;
	b=IwctfOrchwm4fhnOgKLU0pk6W4GWbfOaKE0IO1t4m3ieUqlaKwW/rc3Y3m/3qsEnNhED
	 sMhMX4F97Tuh5amv4buCeQcSxGLVQsYrwVGqKMIWrLY/BiOL45cOlzMS43US1c+RGA0Ue
	 uBjs5it8FUXMmW2pE6U5mhF7Qvgt8/Ov2GMRT5BDI3HISx1JvhdXKsP8iNDmK62gxaFjY
	 oeq0kYBBEat/qlvjgZ5hR9K+UxI35XylKag7d4DkDzisqDS6WhEQws1lbXDnprr5fznnW
	 c1gdojXP9Hgm6+lbkH3VVeanB8khezx2YGXC8s21rnWaPKRo0v3jcNdzEOpkmqBqV2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797993973;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=uWCXQTjDcYPME7EgGNHr1f836FYd16GdoNxLy+raRWE=;
	b=VV3Ug2hqfwP6zhjHsXEMfpGmmtKs8f4gxkqjjPSMsWfUaYm1FZFKcBh5YDWLB14GAOAZ
	 NaXJ7g1jIclgaB2v92peKXu2/Ip6lIBvwEWMcEyJ2CSEhkv3bfGwU6ys9CtYHAt013SO8
	 uR8pwUaMwKa0kVzAoUY0/XjJFl2Xi2Izsaynn8It6cXRXoJ04OELyXqk90KC6ORAaTare
	 DDZPkmd44L2x2kjkxeLNIZoCJ/gYcxN/ed2Mmel76jP03QqXoDNSIDMtsUEcogsQ/TSj1
	 SU/ek/HP8SDGxTupqIXpovcvqGfMXJ1LhBEU6kf//ngURmttPSOJgCz0K/zOlYwGF8w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797993973;
	bh=uWCXQTjDcYPME7EgGNHr1f836FYd16GdoNxLy+raRWE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Rm/6JqFUJiahMcsm/4joMwe0B4gLngvs2yDHGHMcnAhlg//L7Z5SPD09gSAN9s6C9
	 r9sOhms0r/p9aqZDelLxsS4/hRgGj+UovgWe7XLvHKAnUjQAkGf+H4m6LGt3JJGEZ2
	 77L5w+VE0JsqsKF3BN0nmPb0ykd+2XN+yCZjEE7NVvQnseMLpGmVQZuuBdJNY0BQhc
	 jF/OET7cw7lSA2EOmRAhCYfxvCCDoVF/bVEdiyFb/mmiiJqNkbqagKGM9oBWtacvlJ
	 YwX64eqwJIvXEZR4zcisvQs83DnVW3MrM9HtxCPG2az5ECEIdLGF9pRis9ayDqlwbv
	 Xnh4IxacLyOYA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8DF9F80DC7;
	Wed, 23 Dec 2026 02:46:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8C0CF35E
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 02:46:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7E7B4606A8
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 02:46:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 199toJdtnFkd for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 02:46:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 746A36078F
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=136.143.169.11
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=136.143.169.11;
 helo=sender-op-o11.zoho.eu; envelope-from=iav@iav.lv; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256
 header.s=zoho header.b=JLO+gJRG
Received: from sender-op-o11.zoho.eu (sender-op-o11.zoho.eu [136.143.169.11])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 746A36078F
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 02:46:09 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=JLO+gJRGi86fM2hRmihFEoNqjo4fWwh5WQ9ksApx7aPQW2HkorTAnmmbPfiOzuM7qs/fiBMP+a6EWB7riJ/70LA7Q5XtEWtFjwGyuLEHd7dqyVMmlyR67E52Twtmgloh3H4jewmMqa425Est9hVbxSAtKUTbZbPqse9En8hyk50=;
 c=relaxed/relaxed; s=zoho; d=iav.lv; v=1;
 bh=uWCXQTjDcYPME7EgGNHr1f836FYd16GdoNxLy+raRWE=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797993931487105.84953256044093;
 Wed, 23 Dec 2026 03:45:31 +0100 (CET)
Date: Wed, 23 Dec 2026 04:45:30 +0200
From: Igor Velkov <iav@iav.lv>
To: Ricardo Pardini <ricardo@pardini.net>
Cc: u-boot@lists.u-boot-project.org, Simon Glass <sjg@chromium.org>,
 Kever Yang <kever.yang@rock-chips.com>, Eugen Hristev <ehristev@kernel.org>,
 Jon Lin <jon.lin@rock-chips.com>, Tom Rini <trini@konsulko.com>,
 Peng Fan <peng.fan@nxp.com>, Quentin Schulz <quentin.schulz@cherry.de>,
 Quentin Schulz <u-boot@0leil.net>, Jonas Karlman <jonas@kwiboo.se>,
 Heiko Stuebner <heiko@sntech.de>, iav@iav.lv
Subject: Re: [PATCH v2 2/4] ata: dwc_ahci: get the PHY from the sata-port
 subnodes if any
Message-ID: <20261223-044500-re-rk356x-sata-7c1e94d2@iav.lv>
In-Reply-To: <20261127-rk3588-sata-fixes-v2027-01-v2-2-dbdf7770972a@pardini.net>
References: <20261127-rk3588-sata-fixes-v2027-01-v2-0-dbdf7770972a@pardini.net>
 <20261127-rk3588-sata-fixes-v2027-01-v2-2-dbdf7770972a@pardini.net>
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

On Fri, Nov 27, 2026 at 14:12 +0100, Ricardo Pardini wrote:
> This fixes probing on RK3588 and on RK356x sata1/sata2, whose DTs
> have the PHY in sata-port@0.

Tested on RK3568 (ODROID-M1, sata2) with a 6 TB HGST disk and the whole
series on top of v2027.01-rc5. Without the series "scsi scan" fails with
"can't get the phy from DT". With it the disk is found, the link is at
6 Gb/s and the capacity matches Linux (11721045168 sectors).

Tested-by: Igor Velkov <iav@iav.lv> # ODROID-M1

Igor
