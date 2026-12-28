Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8F5606A335
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 20:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kIBJoUbG;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=l2PzMAPF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E0FDF80AFE;
	Mon, 28 Dec 2026 20:45:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f1JNi590hnAB; Mon, 28 Dec 2026 20:45:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 06CAA80B00
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798490710;
	b=ooZwC6HnD85EvQ/VYSCxakOyOBbv9k7HEx7hAx/EXkFqBxbA3SI3bXa7d2bFPGurwRo3
	 YMzrk1oA63+RhTIyYlUneU44tzwag9UQO8SV2UWGJ26TRDHH8tpUlyl6zCM+TKM1zi0zR
	 qImy45KvyVnfFtfqj+hFAT2Nn6v5zHP7wt0ThLFFMC+6/HjSxy7uXLtFfx2hdPmXD8IZo
	 LpTiJuOprbO1LznQimlL2EVYR0p1/1uv9DEQ0RnSxnNrSmS54hkkzKFEuBVpwFJ14LCeH
	 WwTo6BCMnWxhokuyHh2DXDWqfPt01zaL1lZtLwZJJ7XVXul7EnmXtFmkiAZzaC+3cKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798490710;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Provags-ID:UI-OutboundReport:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jYFFbmdS2OmkTfE3+8GSaH49xBtYXwTlujuYBWH6Y6A=;
	b=KEMyZpBOcd1XNhBi5WzsmITvN5heazyI2XMbkOylNHUbv5pcUmpLUtcbp1DgxsGOM4do
	 9V5tbrY/MOCMjBvrEuJbCsxIOlarS8K6mhlNIPaD52glf6D4KSRyKRPxWW3kY8eJsnU6g
	 Hkgo9fs5d45Zs0pp6AkSGVqLCCQFJYIzUCV37wqb243oz5ht96HoGKMXsF+FGgJs8Bmyw
	 2Y6O1uwPUDunDhf8yRMhOR+aAYJThXYHdwmWpYL7LPLnKOCwyafU1Oe6p2ExCyeQtuf49
	 vmMSbVHAjRNTYKVhncYh09Bb+9BlSw5SPUhUFmLBL0CK9qYFCS9FFxn/HFXCLkDnk0A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798490710;
	bh=jYFFbmdS2OmkTfE3+8GSaH49xBtYXwTlujuYBWH6Y6A=;
	h=Date:From:To:CC:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kIBJoUbGAqC5N3swpzjSvHdtKk/nL4enaARtdiNncFFyGTq45emOxRMFvQoU/ZljU
	 zzaA0yZ2XV8p3n2JRhpmO/BYMobRJ00QyEbBZ18y0xOhV0PelDY0PIXDU7ngAEUHZl
	 5TPuAqNdmA5RIVNbv5f0jc6oWHaY2VvUOwEitG8zEbRUvu+iI0vOWWdwbPCdMdK6hW
	 HKZGyNfuv8t8PZ4Vi2YDH5TLh6pYs97PUveZdspqrwNN3RsR5tcXe3v4wNEOk5zMl0
	 RFR8E0OcnyfDXTFXeNJRMrRoHnMsM1uncTMnIBhrMFWe9zGI8GFSJd3puAuc/hMKYK
	 mZwoOAFErjKbA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 06CAA80B00;
	Mon, 28 Dec 2026 20:45:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 62FE743
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 20:45:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 45A784010B
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 20:45:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 41KInbIHbnVS for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 20:45:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org BD5D1400A2
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=212.227.15.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.15;
 helo=mout.gmx.net; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de
 header.a=rsa-sha256 header.s=s31663417 header.b=l2PzMAPF
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BD5D1400A2
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 20:45:02 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798490700; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:WT5+YACHUVu3fgy5Ff6aDo58Vmiw
 BmhnJ2sCmTW+ug8wB0ysAwHbtkTM6eYtaZwWxLrcksQjkEuiiuMd8aZ1fP/EF83891geLnPY6RN
 J9yoYmzYjg64ZUG26zw+Tp0F8ErpqMqccoe20OgeDxcq7GjKRC3VQ8kAHs+KdLflX3kfTq1xIQ2
 Y3n6q1WgziwFexakBjeFZLoigVJUeJjYORkxRGaLjfGvZqJneqxWKpGRs+A8DvH6QSaP5ZqvMCq
 +BxvlME4amCeBbkZ4YgbHf21r9rWOLFzc5Sf9XGOc0xW2OpM0fBYcFQ1rjzvoUyJy9Cr6XYVJzL
 rcPiuTRi3do0ew==;
Message-Instance: m=1; h=sha256: fHy4nzGnWFDHsmRI5k4+cRyLKFaVeF7BqMbcG2uHQxA=:
 jYFFbmdS2OmkTfE3+8GSaH49xBtYXwTlujuYBWH6Y6A=, sha512:
 Ap5mAgR8YgDmdOGyu9lPJlG4p0qJDj5uIK9ZHg2u0wYUyrwHM7WAEBoFbr8nkA+Liw+XpXFDHduoA/NdcdHDuw==:
 B7hrINz6xsVI86aZx0bRzsJ43zs6MkPs50pMWkcbleiCwPwCUAIJze2hQB/oWcHZuK6TWLbw6yFyUI/hZqgDjA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1798490669; x=1799095469; i=xypron.glpk@gmx.de;
 bh=jYFFbmdS2OmkTfE3+8GSaH49xBtYXwTlujuYBWH6Y6A=;
 h=X-UI-Sender-Class:Date:From:To:CC:Subject:In-Reply-To:References:
 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=l2PzMAPF50gzL4C3RJW+ntL5tSKO1RYUMUXBhIm3wIorQ5vZIPUtrxmen2RCzOyL
 sls4HexVQodW4nfJ25lTSJyQzIA/qgP5+0rUm9Mj9+yEvL6OuuhO9rSSrYYjyk4q9
 kkMQ29OhszV3iOYCV6GidToRuNjnPiYjOHu9k6yEpgKdssqTjcBdOdU7+fc2Ggc/C
 JKg4QzQM+j0cR5UbFA/GkPuN/WHJPDr9hT++atDgYIiUryiWF3LhQ7CEiIyV39p7u
 bpvg4oihLGflpKFaS9HX7gaqKA47372Z3mz3TlAhx+9uSgub0ZhwnRyCf31gvLJMw
 UuwZEAVHgBfpb6DubA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MZCfD-1xmwQO1MXZ-00MbjG; Mon, 28
 Dec 2026 21:44:29 +0100
Date: Mon, 28 Dec 2026 21:44:22 +0100
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: Daniel Golle <daniel@makrotopia.org>
CC: Tom Rini <trini@konsulko.com>, Sam Shih <sam.shih@mediatek.com>,
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>,
 Michal Simek <michal.simek@amd.com>, Ye Li <ye.li@nxp.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Peter Robinson <pbrobinson@gmail.com>, Johan Jonker <jbx6244@gmail.com>,
 Alexey Charkov <alchark@flipper.net>, David Lechner <dlechner@baylibre.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Ludwig Nussel <ludwig.nussel@siemens.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Carlo Caione <ccaione@baylibre.com>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Jerome Forissier <jerome.forissier@arm.com>, u-boot@lists.u-boot-project.org, 
 openwrt-devel@lists.openwrt.org
Subject: Re: [PATCH v2 0/7] bootstd: Add a bootmeth for OpenWrt FIT images
User-Agent: Thunderbird for Android
In-Reply-To: <azK_txDQCreYKdig@makrotopia.org>
References: <cover.1798086514.git.daniel@makrotopia.org>
 <B6437066-48F4-4A14-BA42-91294753D653@gmx.de>
 <azK_txDQCreYKdig@makrotopia.org>
Message-ID: <FBFDA161-ED1D-4A89-A15B-830DD5BE04CA@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:F5yy4dSGLsHRoLLWd40aCwlLzf2r/BqMANDWRxn4NRnECiS+vSD
 oY3QFzBBSYeMj34lL65ykW4PiqXvFp+OBYDoccTSctNMwx/MWUWvyG8b6+vq3U6IL0BuW3M
 fO0W8pZJqHg2IGq19IoeP3rbQvMHIUdBEFCDCe2woookI74SXhpYbofmsXfhwogMg6aY3K2
 uPxb+WysbfThbF6OPvmZQ==
UI-OutboundReport: notjunk:1;M01:P0:D2uCuhVsQjc=;QBIVYzwKI2zmg9Q2tvPIpHKuIoF
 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
 oaaa+LA8zJL/lR3wrmC4RCDv
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 28=2E Dezember 2026 20:59:51 MEZ schrieb Daniel Golle <daniel@makrotopia=
=2Eorg>:
>Hi Heinrich,
>
>On Mon, Dec 28, 2026 at 08:48:44PM +0100, Heinrich Schuchardt wrote:
>> Am 28=2E Dezember 2026 19:53:52 MEZ schrieb Daniel Golle <daniel@makrot=
opia=2Eorg>:
>> >OpenWrt firmware images are FITs written straight to a partition=2E Th=
e
>> >FIT holds the kernel, the devicetree and, for a regular image, the roo=
t
>> >filesystem as a loadable of type filesystem, which Linux maps from
>> >storage as /dev/fit0=2E So far OpenWrt boots them with board-specific
>> >scripts in the environment=2E
>> >
>> >This series adds a bootmeth formalizing and enhancing the OpenWrt boot
>> >convention=2E It is also the first user of imagemap, which was designe=
d
>> >with this bootmeth in mind=2E It aims to add the framework and a minim=
al
>> >viable path to boot=2E
>> >
>> >It looks at the partitions of block devices, accepts those holding a
>> >FIT and boots one through bootm with an imagemap, so that only the FIT
>> >metadata and the images U-Boot needs are read=2E The only thing it
>> >changes on the kernel command line is the root device: root=3D/dev/fit=
0
>> >for a plain filesystem image, root=3D/dev/dm-0 for one using dm-verity=
,
>> >both with rootwait, and nothing for an image without a filesystem=2E
>>=20
>> Hello Daniel,
>>=20
>> OpenWRT is a major user of U-Boot and aligning it with upstream U-Boot =
is welcome=2E But I see a lack of information in this series=2E
>>=20
>> The cover-letter should not only mention what is done but also why=2E
>>=20
>> Could you, please, explain why OpenWRT cannot be booted with an existin=
g boot method and what the benefit of the new boot method will be=2E
>
>I think much of it has been explained in the RFC series:
>
>https://lore=2Ekernel=2Eorg/u-boot/cover=2E1771275704=2Egit=2Edaniel@makr=
otopia=2Eorg/
>
>especially the section "Background: Why OpenWrt needs its own boot method=
"
>was written to answer exactly this question=2E
>
>Do you mean that this should become part of the in-tree documentation, or
>did you just lack context which the cover-letter should have explained?

Hello Daniel,

For the cover-letter a sentence pointing to the URL would be adequate=2E

It would be great if you could add the essence of that mail to the boot me=
thod documentation=2E

Thank you for the great work that the OpenWRT developers are delivering=2E=
 A number of my devices are running it=2E It is impressive how flawless upd=
ates work=2E

Best regards

Heinrich


