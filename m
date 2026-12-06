Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3053606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 05:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Y09L93Qp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7sDtwa4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6917F810E3;
	Sun,  6 Dec 2026 05:22:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MyN7HFMpOjbx; Sun,  6 Dec 2026 05:22:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 80DBE810D9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796534530;
	b=HsiMFXt8doZ1h/iXeIZAvyN8oRoUAmERwmusALBS2oVFsqWP6e6kYKSrhdQhquCFOGf8
	 RcQ1rLS8pQWwTneftNUKVUIEBbyYJ51qFsnqtdsfYsAeQcqwKnSGP4uf1CqNOuoedysFr
	 f7SpEaHWX+pROQ0fMMej/Vcv3CZvKCtM4/6vVg0kbcKK1xGS359IBjjhmqwHeAU2RyenK
	 3uYjODKzXhE21ABlO1rTL0CEl4AJOQFOxC1W294TR3dfEZJBfwBpTH+KADRUr3nTvkQYy
	 7B5/IhKLAfbD1VhGhTT61WJ652qsEAdmPwBeMJDLe6QunFf9iPfxQruWU1RRH4nY35w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796534530;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7tzOVo+/er1uwa6sUK95hhTRNdmzAZD/aX9oJ7Gcpfs=;
	b=F5dlHhgRtTyse9GgnjjKS5mczVED1lBkLv/gd0DLxORQuiAc2+7cJ4TILRxC7KToAbMF
	 n4M1VZSuVvjc9yHrkfmrK/rtHNnNiDnyzZHG2ArOMazUvXttbNs8gFcOTZgOVeJd9ogWH
	 jD7sGEg4CpfumdNDvU8Yx8QJLr+OwVbgaru1AKtejUXoT0/gYfi62PpoEdsg7QCH1J3eB
	 qotBEeBw+UcAdF+WR+k7Q+dkHu7nv+A2cG1PXTx2GZQozI6zcS1LxORZtIH7+fA9dhVBq
	 ixYvf95qF48xe5cLa706+70B4gGCuAMWQHRtKz3Tf+ddshy7kq4k5kSspqbnoqpkkuw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796534530;
	bh=7tzOVo+/er1uwa6sUK95hhTRNdmzAZD/aX9oJ7Gcpfs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Y09L93QpQZmGgHTKgO0xRoTtcGolR6/wXcZs9EpAInFOCHTEWp3pW9oAniQysRcWU
	 bPFMRcbSahg6nWeztaszdsOMsTUyN9nmqK3uSKQiHrMp/QPs1XBTkeRblYLktlQqmZ
	 C+k4J+cCTV7lsODaxDxonHXooTy5ij3NOaVhQTHKi+uGob5TXYQJE8E/hG/dspQ6Mt
	 msA2nRhq02lItgzl4aYgZyfMQkOSEPwSVGvfEeYmSv2qnNz4KBxesljfostNcuAGAR
	 BrITjSioVwaOkHnAjXdn9wmQumxABYjS3e/6poSEtWj1FWhvfPlMprkdKKZrCWagX9
	 JMWNCXIUgqvMw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 80DBE810D9;
	Sun,  6 Dec 2026 05:22:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C7BBD158
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 00:58:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B97EB40715
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 00:58:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HbnN1XyoykUS for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 00:58:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 735F040681
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::132"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::132; helo=mail-lf1-x132.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=M7sDtwa4
Received: from mail-lf1-x132.google.com (mail-lf1-x132.google.com
 [IPv6:2a00:1450:4864:20::132])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 735F040681
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 00:58:01 +0000 (UTC)
Received: by mail-lf1-x132.google.com with SMTP id
 2adb3069b0e04-5c0a520df2eso1684430e87.0
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 16:58:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796518679; x=1797123479;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7tzOVo+/er1uwa6sUK95hhTRNdmzAZD/aX9oJ7Gcpfs=;
 b=M7sDtwa4ymMT/OBkFAaZ7BI/x3wWuxnpJ2RfMLmH5iQ1qPeQXKJH5OhcoqW0QzoZL0
 MrspDuuValLaAhOqx+DjDFlRVM9CkbVnFjc40oVDyPcE2ublJhTdGVHrmSHLRXG3WsX0
 7UOKWO6RJ8F6V9voE3mWCOpSunrm6wZIzamVaboeiy3oDKxYfE9Wcrg37JGGHLHpE3s8
 UVFsYLf0Ffws7NtNTWH/ZCbbuO7I20w9xcskx5t+8V7XRXkxmX6ZQZaMadMdlX1juHoO
 REl8XeoeVPL1mZMin51rAjGr/U6ar/jWJveDuCfO9S4lelWHzH81UO0+jjEBwrm/QXQp
 ISpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796518679; x=1797123479;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7tzOVo+/er1uwa6sUK95hhTRNdmzAZD/aX9oJ7Gcpfs=;
 b=FTbsuugX9++aN0gqv3a9cGhghPRBCLBD+AwwZF8lsMIgMiODM/jpno2hbaUPdPvERY
 BeKCL7n9t5O8zi5GmiNGp6nx+2B7jLYjl6h70Fj+AYDOFRY+oMG/+IAIt+P0FdSrVSYb
 b+wWbxlH4BGpt+K2mWVLKD65m+NUgOuDSDkI2QZS2IlPM0SsV16hi0G7YJDvN5qBjzE7
 qkXF6EvfVJRvF3yNCdlTFRW0sKlRRvMdwVdXEj3rF1ygIHMKfvx/Xf3FqAqwTw0dEAhX
 yipBdXwTN/ONW6XAuPN4RLoi2bWedxTAC1liHSjJo1Ua/jehHYooO1DMM8RnSttFYopj
 vauA==
X-Gm-Message-State: AB4q+uHbInz09mH75rUenCjfwtbBGTYvQk3n64lMkXnSYVQ0KrH445bc
 50b/0ULDvvuitnpQCpPm/+XqOrByE0n32LmyekGpBscKZVJaZVCPUOUCi1BBJNxMCTLdaw+WLHo
 V3hPACL4/CU4dJ5XwYlDXtgRU3UYhw4Q=
X-Gm-Gg: AZFdTZcAb3DdMlyyRFcx9uzNlyB0IvCVsDjUyoaQaDGwVXP0Yte9kymBfaJGSU4zMG1
 /bBYzv3jlD/D7CN15jv3NgjsJfu1ucB7QwM8cEhzy51/36HSK49K5uxwDzcaO0/bgDUIRGkhipC
 3FkurYPl79oScOHyaNkK41UdXCkLGSIttRS6oFIuGaCj1Y26pQHqHNmxo5sirOFGnM5lIBsItWk
 3Yx+1skt3/ll1MIyO+bxP6KEjZpVpkmvPMsSjctQCAADcc/7m7MepWPvgHRYW/I0My9mCbrBG00
 88rLCX3IiRaLn/fJ31FK8tN804pdhJpnkIhhY41flBms1A1xZI6tcj+Pt2CN/I6f+G7ANF2brCE
 TF38MWOb+Qkq/27ScHj5BX66vsc35ox2p8wRABXcScr352FC+vM7U93UBx5Bzg54Er2GzkiX5Mb
 cDWFg/SSMkqSTGOzm7E2ymY6JA/Lb/eZxCbtbBCQECRw6U+rs=
X-Received: by 2002:a05:6512:3d93:b0:5c1:ac5a:52e6 with SMTP id
 2adb3069b0e04-5c38616f439mr1549707e87.24.1796518679275; Sat, 05 Dec 2026
 16:57:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Sat, 5 Dec 2026 21:57:47 -0300
X-Gm-Features: Aa3M54qkyFFsxFZdL7ngTNrcf-2tqbDBAhLMKtvHvm1uGMR-0FWiA4JFj-Gkk5A
Message-ID: <CAOMZO5BPABGY6jWobGub4WBqCLc6KKJCX=kA0hzCFaAMK7DvHg@mail.gmail.com>
Subject: Re: [PATCH v3 00/26] Support display on the BSH SMM S2/PRO boards
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: u-boot@lists.u-boot-project.org, Heiko Schocher <hs@nabladev.com>, 
 linux-amarula@amarulasolutions.com, Peng Fan <peng.fan@nxp.com>, 
 simon.holesch@bshg.com, Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Valeriy.Yatsenko@bshg.com, Leonhard Hesse <leonhard.hesse@bshg.com>, 
 michael@amarulasolutions.com, Miquel Raynal <miquel.raynal@bootlin.com>, 
 Anatolij Gustschin <ag.dev.uboot@gmail.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Brian Ruley <brian.ruley@gehealthcare.com>,
 David Lechner <dlechner@baylibre.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Jaehoon Chung <jh80.chung@samsung.com>, 
 Joe Hershberger <joe.hershberger@ni.com>, Johan Jonker <jbx6244@gmail.com>, 
 Julien Stephan <jstephan@baylibre.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Maksim Kiselev <bigunclemax@gmail.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>, 
 Minkyu Kang <mk7.kang@samsung.com>, "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>,
 Vinod Koul <vkoul@kernel.org>, 
 Ye Li <ye.li@nxp.com>, u-boot-amlogic@groups.io
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Sun, 06 Dec 2026 05:22:04 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dario,

On Wed, Dec 2, 2026 at 7:27=E2=80=AFAM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:
>
> This series was created out of the need to support simple-framebuffer
> for BSH boards SMM_S2 and SMM_S2PRO. To achieve this goal, it was
> necessary to develop additional code and/or drivers for all the required
> components (i. e. clock, power domain, video, etc.).
>
> Compared to v2, the panel runs at 60 Hz, as in the changes submitted
> for the Linux driver [1], and the DSIM bridge is set up as the Linux
> driver does, so that Linux can take over the running display without
> a modeset [2].
>
> Tested on the BSH SMM S2 PRO.
>
> [1] https://lore.kernel.org/r/20261202100443.565075-1-dario.binacchi@amar=
ulasolutions.com
> [2] https://lore.kernel.org/r/20261122153032.2782768-1-dario.binacchi@ama=
rulasolutions.com

Thanks for working on this.

This series touches several independent subsystems and introduces
significant changes to the common clock, PHY and video frameworks.

Could you please split it into smaller, subsystem-specific series?

In particular, it would be good to have the common clock framework
changes, D-PHY changes and video framework changes reviewed separately
by the respective subsystem maintainers.

This would make the review process easier and allow independent fixes
and improvements to be merged without having to wait for the entire
display enablement series.

Providing a branch with all the patches applied would also be helpful
for integration
testing.
