Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F2E606A31A
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 21:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ubahuVfI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktGDvCW9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5FA3F40738;
	Mon, 30 Nov 2026 21:12:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JFiZ9KvF6aXb; Mon, 30 Nov 2026 21:12:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A011140728
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796073174;
	b=TdPuky1UJWs++KSOyzcGmRkeXFa2RaILFmS7Hz6+vGYKSOK7NAcibNuEYFsVQAbuDp8w
	 EZ97QBrR5+62492Hq9V+w6uRoMhxWSudshbSQOgzVtYXAAGy0Wafim1Fn2Ouiksp18Jmu
	 ctfM4eRC8+/oN2ZMi8FcjQ1pWMRuBoRTu5aH3KUhDzPws2Dts3UXFyuCha5a08oCGIuB0
	 8PQ/AoLtdE8QHnfq3QIPPlHZwTJKog1RSEqIPbcQMREHzzACwCDKdOPQnKpfJd1m6+glN
	 i7Mrj00A3Y0+PSMkyo0Vw4fsjXYAXugBCeUBr7dlIVoumlM3NuIkjGM1vWuI1A4/vNg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796073174;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=sTVp4cQPR6/tb7NmOpbPY/rOy8PHfVND62f+OMm0MFQ=;
	b=AzaRyFZEFndaC+3w2IvTpn4J4orOIuzC3bK8yHWglvrrPh4tBXDvXjuQABULX/otIrta
	 vjyx6VTtWiXzFbQZn5T+FJ1uFB1E3IRSGy7WB8cBpGJlpBIynXB8dJ4kwAyfcjjVM/dZw
	 yPnz3qdShB8Fctk0EWgUY38mCtsEWIq1UnaHB5NBYTEXj7oTpSCZTajs7ew7jHSTHfem3
	 fMZbDeXT4D9o19KnGfUJRRpeFY0tXH1qO8RFCmq88RU/V0MAPise37wk2p9YFKfxGyoxy
	 ZyD2Z6+63GhI124iPiXs2Xza/6n/eb7KopK9CxRiC50D5+/MoBTnyDIX/HQL72fV8Hg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796073174;
	bh=sTVp4cQPR6/tb7NmOpbPY/rOy8PHfVND62f+OMm0MFQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ubahuVfIaW3zLOzU65ok4GbCyEKTX5vGLBmqMwdiWANZImE7Uhr9RV1CPEMcgFp3y
	 iW14LeR8LOuFqPXeB5PdHK0ePJBFhXZYwpl0CET2OvA1w/4sFXBUunmzMOqNL4KPTL
	 8Dud560DVhYeN0w+8PG/ZDqYiAjqH1jcG6SEU4NGtOBjQvwR8UH3dolPeTk1+Q3eao
	 cCEc8smohtj8/OZdKyFOn9sWvBOUAaQXm1RYgLmNLwASuaYgV6UtNWeJqT7Vke59qZ
	 NyIELlaIQqvJx+YjdFiH3YBmsErLnjCv6wwY5zS7JYfcFlrPPcjmyHhYXogg612hYn
	 dfFXf12ZytblQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A011140728;
	Mon, 30 Nov 2026 21:12:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 55290325
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 21:12:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3EE34607B8
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 21:12:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lJ4IplLhP00Z for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 21:12:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9A17660766
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=linusw@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ktGDvCW9
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9A17660766
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 21:12:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3DE1F45157
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 21:12:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 009531F00934
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 21:12:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796073171;
 bh=sTVp4cQPR6/tb7NmOpbPY/rOy8PHfVND62f+OMm0MFQ=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc;
 b=ktGDvCW9HY7PNX8CFY27rRkdn7OQ1XLBq6lynqx7bUcCf6Qw95y8dF4xG6vE/v1Qe
 GCut8izoK1X6RhCAM+mRvIiRBfkDbfW9qx/k+CyIIfmwKZig+8/GpWf8bCoBgeZv2Q
 Z+fbLcPxebAo4YchRE//LMXMzE9EZ0Q5DIpnYZxkImrMaF7qvG4twKNDcYlOK5t1h+
 iJNrtnat0V758gJ1sgUMWWOIdjjyb7Y4jbHfBsKxn7tRI8LwjhSUKkuU2i9Z+0d0ps
 3ibC2Gl566sol1cR37Ex7UXiTrp9cVKyTx3nNHWsm3MNkJV0eU7NZUmVBkPIjxXdsS
 ew64mV5kVdfVg==
Received: by mail-lj1-f178.google.com with SMTP id
 38308e7fff4ca-3ae85e3685cso78072241fa.2
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 13:12:50 -0800 (PST)
X-Gm-Message-State: APuU4Z/ZJJI/c4P2e28xbiXejnQ+Rn17vtALWyUM7IZ1inEsgHMdir33
 JVF62en+yBi3PYIdRia2PuB+B3L8pgOoGMAk/9YcLpsmqSIHXPYytT7AZPjssQvheHPyvVGDFgi
 5QvIla3xY5NxOQsA5bndAOArgVAhQENA=
X-Received: by 2002:a05:6512:3d0b:b0:5c1:4fda:9a09 with SMTP id
 2adb3069b0e04-5c1bc8a66b3mr9558763e87.63.1796073169641; Mon, 30 Nov 2026
 13:12:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123-sl2619_base-v2-0-9e3b28c77cda@bootlin.com>
 <20261123-sl2619_base-v2-6-9e3b28c77cda@bootlin.com>
 <CAD++jLmAwPAKSqsR05UqY8q+0Ln=+95eTtTkYbOWRrGFb2c3nQ@mail.gmail.com>
 <95c20d0c-21a6-4846-b769-91cee2996a51@bootlin.com>
In-Reply-To: <95c20d0c-21a6-4846-b769-91cee2996a51@bootlin.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:12:37 +0100
X-Gmail-Original-Message-ID: <CAD++jL=ULzaO9V_ipYDG_kxk1ruxBUpsuHowJTZhHi0ZkKMePA@mail.gmail.com>
X-Gm-Features: Aa3M54qdKuL-hZal_37HK4CaihO5eUhff3cX5ZypoCFkepdRAHrP_3rBs3XeR0k
Message-ID: <CAD++jL=ULzaO9V_ipYDG_kxk1ruxBUpsuHowJTZhHi0ZkKMePA@mail.gmail.com>
Subject: Re: [PATCH v2 6/8] pinctrl: synaptics: Add sl2610 SoC family pinctrl
 driver
To: Richard GENOUD <richard.genoud@bootlin.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Terry Zhou <terryzhou05@gmail.com>, 
 Casey Connolly <casey.connolly@linaro.org>, Johan Jonker <jbx6244@gmail.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Michal Simek <michal.simek@amd.com>,
 Michael Srba <Michael.Srba@seznam.cz>, Chris Packham <judge.packham@gmail.com>,
 Adam Ford <aford173@gmail.com>, Marek Vasut <marex@nabladev.com>, 
 Lukasz Majewski <lukma@nabladev.com>, Anshul Dalal <anshuld@ti.com>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, Peng Fan <peng.fan@nxp.com>, 
 Alexander Sverdlin <alexander.sverdlin@siemens.com>,
 Billy Tsai <billy_tsai@aspeedtech.com>, 
 David Lechner <dlechner@baylibre.com>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Torsten Duwe <duwe@suse.de>, Ryan Chen <ryan_chen@aspeedtech.com>, 
 Guodong Xu <guodong@riscstar.com>, Yixun Lan <dlan@kernel.org>, 
 Jisheng Zhang <jszhang@kernel.org>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 8:45=E2=80=AFAM Richard GENOUD
<richard.genoud@bootlin.com> wrote:
> Le 26/11/2026 =C3=A0 14:01, Linus Walleij a =C3=A9crit :
> > On Mon, Nov 23, 2026 at 3:23=E2=80=AFPM Richard Genoud (Synaptics)
> > <richard.genoud@bootlin.com> wrote:
> >
> >> Add support for Synaptics SL2610 SoCs family pin controller.
> >
> > Why does it seem to be two competing series floating for the same
> > SoC? Could you and Jisheng coordinate yourselves.
> Well, this series is for U-Boot, and Jisheng's series is for Linux
>
> So I don't see any competition here right?

No you're right of course, it all just lands in my inbox and sometimes
similar topics can confuse me.

Go ahead and it looks good!

Yours,
Linus Walleij
