Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 688E8606A31A
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 19:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=N4Np1h7C;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Yhkkh4r1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 19FDA60621;
	Sun, 20 Dec 2026 19:52:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7sTDo4OMGanG; Sun, 20 Dec 2026 19:52:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 298E36061C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797796327;
	b=L5Q4Lim/RuqOB6YcL6vvyl/VYLvIMopcBGd4/ehIqIBH1f/Pa6olIgf7bFJw9/4RlA72
	 Cfw+kcgyCsbHJrITazioRJ88qk8RErQ6BHFL+wS3P6VHZ1cZY61UYCBU1awEx6sUQodWj
	 vRZ6MPDub3dahq22h6b43e04mqDSKfDsf/r1FndVnhq5KhIe5+COp8jWJH/QT0D0QI0DG
	 +F2xtl0WFVWF2L17ZvyN+6Q3unaBLX7axi3LzTxpp81P/WlYWEjVsHsFNPhuCC3IdGlW1
	 lzhAYRwRqP/z5AAdNHP4pMn2Y8Qcq47AOAXVC/rIGY2kDTbtL+LP+0TVtG3xzlaUKfA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797796327;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Provags-ID:UI-OutboundReport:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=U47vFKMtuHbNr1QBkhGzocwAJHwQYo10mEI26aH6Uek=;
	b=PuBWXRvR2BN9dzAA9rHYQlyPXJ/NM3s6jcASmclO8h+3dIjuRGvi8relBsJEt40TvCwI
	 WwqFWhjM/j876EY+Dmm3ccT7lJYYBzKqFo97cXI8mFWiT/bKiQMND7tmxd/k7Pc8o7HTp
	 M2rg5uhUoIDqdAWH1DeZnPRUQ3HbkpKQZSud+n5VfUBbsIewRfBf189dMdoCO8mhMyaED
	 Af3TVARSxR/7Dc8RWNFrbMwkmB4o75GxcQkeIQJVbULuZ8NOwZo+fEsiUl40UQPqcN2v4
	 hV9xjYTBCAZD4h17O59ZOPYxFq8dx4qGpj547s11UoUgN8hDPlrkGhmOQR8a0qroYYA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmx.de;
	dkim=pass header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Yhkkh4r1;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797796327;
	bh=U47vFKMtuHbNr1QBkhGzocwAJHwQYo10mEI26aH6Uek=;
	h=Date:From:To:CC:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=N4Np1h7ClaVmUbibtCOhLOU76A7go6QqOLlZGGw6/hrMzXqXO383L5Ah7cuDXKjER
	 ZIwvbbewjgSG1cMsTUKUB5TgKoPlPdJtQ1XsTTgxyTuwov1iQDZOJ3sSBcoN6cdbGw
	 R+ds3sV5fwx93ZnURy5EYFhekE7aTHWBkePh9A90TXtxWyxu9XSma7u7uJBiJB+ton
	 2IVi1BvYyHPKiAOdMs9ggF3HWQD2wejJEJXvtwSf38LBO2CrCLhqwe2BIOdlPrhHvp
	 6mFWvkIDcw60jYxPCCgikcEFT+q56M7/zRiFR37pYwUZEyKwh1D9hRzDcAHVi3Gx15
	 2msOWDyKRiZyg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 298E36061C;
	Sun, 20 Dec 2026 19:52:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0FFEAD32
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 19:52:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 01C136061C
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 19:52:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id omua3su567Rx for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 19:52:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 481F960615
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=212.227.15.19
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.19;
 helo=mout.gmx.net; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256
 header.s=s31663417 header.b=Yhkkh4r1
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 481F960615
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 19:52:03 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797796321; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:EiBQbOyZCAprsenO72CZtvXsLr4T
 1fhzq+m4qUUIPcbfcTlhBJdw4B8dOBs7zw78Pvv5nBefjR8FKsIb5KEPyoyeTgXBhyesFAidDBW
 feiWnAR1iVMnnkXIPMqlBxgJ31AO0gxE6JPIacelS+lOS/uB3Q37w/NoqbtwciG6lWRWUhk17V0
 zbdC86vJbkCFqK7IEHwK52QlWGpVLI7/MiFp2yqlpqYN/veOrWVUvpaP0oFCLWjxAefD1o7hBw4
 ZzusDs6aAeWZeVCPjkxbRnsieavVzAfMhZtu0twU9Ms32UXfRNAEUd0jvCs4d0C/AEsLe7Wp+3K
 1PUcCA8II8+USg==;
Message-Instance: m=1; h=sha256: mUs24BmyfecTedzRj7QFh8hRrQNt+8+rtCr35CAQzc4=:
 AHWwF/U0E2mNzj+tNCN2Cq81unc587rf1sCv1ANn3hY=, sha512:
 QbtO0ybQmp0widneY/4Cj/UZlId529XdSX7Dr9cEXTiculx+VIeU5OuXFUDjHwTLcmdMQrb5BFnFiXFGgqwyMQ==:
 qe+SPHX4NgtW3bUwehqAlMjzl+wHJAtZ48GT+pYi3DS1l+PqSDI6oTbaBrRifHG70ar8ERXngEk62FRJfD2fqw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797796319; x=1798401119; i=xypron.glpk@gmx.de;
 bh=U47vFKMtuHbNr1QBkhGzocwAJHwQYo10mEI26aH6Uek=;
 h=X-UI-Sender-Class:Date:From:To:CC:Subject:In-Reply-To:References:
 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=Yhkkh4r1q28MqEnYF6OxScCue+MMNRfx5Exzj83vfbV37w8sg8p4V5PWOw0vYb5N
 SSLYCs5qrpQRGeXUisAHX8KRV2Oe3jAoFGZ1rZ56BoiFbeZ/RCyFF97rWiQ6vgRF+
 JM2KtzPPLZEi1OT9aZ4jvyltr4jbXcyCV+0VFpCc+pwUK1WTF1V8xgPszIaOiHiDN
 SL1e8gnqtnHL26GT4ycMTskTydumf1ciOFq4seinKgalaldbzGkO56YaDru/zjukJ
 WCPe1RM5soYglnx2H152UPwReAlQpaluLYtxDfMD0v6kwVpv9til5ly413qocWq+s
 Fw3SjABFUxbW+MigeQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MXXyP-1xsKA40KD9-00PMIh; Sun, 20
 Dec 2026 20:51:59 +0100
Date: Sun, 20 Dec 2026 20:51:56 +0100
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: petr.hodina@protonmail.com,
 Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>,
 u-boot@lists.u-boot-project.org
CC: Anatolij Gustschin <ag.dev.uboot@gmail.com>, Tom Rini <trini@konsulko.com>,
 Igor Belwon <igor.belwon@mentallysanemainliners.org>,
 Aelin Reidel <aelin@mainlining.org>, Luca Weiss <luca.weiss@fairphone.com>,
 Simon Glass <sjg@chromium.org>, Quentin Schulz <quentin.schulz@cherry.de>,
 David Heidelberg <david@ixit.cz>, Petr Pavlata <petr@acrux.cz>,
 Petr Hodina <petr.hodina@protonmail.com>,
 David Lechner <dlechner@baylibre.com>,
 Julien Stephan <jstephan@baylibre.com>, Johan Jonker <jbx6244@gmail.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>,
 Aristo Chen <aristo.chen@canonical.com>,
 Daniel Golle <daniel@makrotopia.org>,
 Casey Connolly <casey.connolly@linaro.org>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v2_0/4=5D_video=3A_make_the_al?=
 =?US-ASCII?Q?pha_byte_of_32-bit_pixels_configurable?=
User-Agent: Thunderbird for Android
In-Reply-To: <20261219-b4-simplefb-a8r8g8b8-v2-0-6d209b8ae432@protonmail.com>
References: <20261219-b4-simplefb-a8r8g8b8-v2-0-6d209b8ae432@protonmail.com>
Message-ID: <28579315-C9F0-4BCE-ACFF-6E95505FC91F@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Dknn30fRBlfU/MzhK0JhM0Eimeh85MHwhHMyFi6k9fSo+nfFLpr
 SOf/8t8dvacVU6U90Cb1BTPwLfjY51bzsv0ah5c3BPYAhTGufqAvzfdXPGEA+zJr4MeDoqV
 0L3jdQB0OP9HSBVY06hNxnh0Jg8LCwaSp5+vrIwImwj7W7HooaiE99KcoialgzNsjSsaWpk
 b+U0izRo2YtQlU8M5BD9Q==
UI-OutboundReport: notjunk:1;M01:P0:aAm16v6+reI=;zMla11rbAaDjZgUuAOIojpURb1f
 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
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 19=2E Dezember 2026 13:49:04 MEZ schrieb Petr Hodina via B4 Relay <devnu=
ll+petr=2Ehodina=2Eprotonmail=2Ecom@kernel=2Eorg>:
>A simple-framebuffer node with format "a8r8g8b8" such as the one on the
>Xiaomi Redmi Note 8 Pro (begonia) stays black as U-Boot leaves the alpha
>byte zero and the display hardware blends the layer as fully transparent=
=2E
>
>Add CONFIG_VIDEO_ALPHA to set that byte=2E It defaults to 0 so affected
>boards need to set it to 0xff=2E

Why do we need a default of 0x00 and a configuration switch?

Are there boards that would fail with 0xFF for alpha?

Best regards

Heinrich


>
>Signed-off-by: Petr Hodina <petr=2Ehodina@protonmail=2Ecom>
>---
>Changes in v2:
>- Drop VIDEO_A8R8G8B8 and the simplefb=2Ec change
>- Add CONFIG_VIDEO_ALPHA, default 0, for console colours and bitmaps
>- Fix TrueType text with a non-zero alpha byte
>- Replace the comma-operator ternary in video_bmp=2Ec
>- Add tests for bitmaps and TrueType text on a 32bpp display
>- Link to v1: https://patch=2Emsgid=2Elink/20261017-b4-simplefb-a8r8g8b8-=
v1-1-ce7e80682a5c@protonmail=2Ecom
>
>To: u-boot@lists=2Eu-boot-project=2Eorg
>Cc: Anatolij Gustschin <ag=2Edev=2Euboot@gmail=2Ecom>
>Cc: Tom Rini <trini@konsulko=2Ecom>
>Cc: Petr Hodina <petr=2Ehodina@protonmail=2Ecom>
>Cc: David Lechner <dlechner@baylibre=2Ecom>
>Cc: Julien Stephan <jstephan@baylibre=2Ecom>
>Cc: Johan Jonker <jbx6244@gmail=2Ecom>
>Cc: Shahriyar Jalayeri <shahriyar@byteray=2Eco=2Euk>
>Cc: Aristo Chen <aristo=2Echen@canonical=2Ecom>
>Cc: Daniel Golle <daniel@makrotopia=2Eorg>
>Cc: Casey Connolly <casey=2Econnolly@linaro=2Eorg>
>
>---
>Petr Hodina (4):
>      video: truetype: ignore the alpha byte of 32-bit colours
>      video: make the alpha byte of 32-bit pixels configurable
>      test: dm: video: check the alpha byte of bitmaps
>      test: dm: video: check TrueType text on a 32bpp display
>
> configs/sandbox_defconfig        |   1 +
> drivers/video/Kconfig            |  12 +++
> drivers/video/console_truetype=2Ec |  32 +++++--
> drivers/video/video-uclass=2Ec     |   4 +-
> drivers/video/video_bmp=2Ec        |  11 ++-
> test/dm/video=2Ec                  | 188 +++++++++++++++++++++++++++++++=
++++++--
> 6 files changed, 233 insertions(+), 15 deletions(-)
>---
>base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
>change-id: 20261016-b4-simplefb-a8r8g8b8-2dc70be64fcb
>
>Best regards,
>-- =20
>Petr Hodina <petr=2Ehodina@protonmail=2Ecom>
>
>

