Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D8C606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 01:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Rf66aO1W;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wp6o3xEM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 58D2840660;
	Tue,  8 Dec 2026 01:06:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ztIznOOsunCT; Tue,  8 Dec 2026 01:06:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B23E940663
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796691978;
	b=sHxv7MHjC5N0Z89WLYwsPnqFqfJrnHUMe02affLMXImOIy78RRTKETj9Wvxc6scQxrLb
	 VSd41BM0IObKM/T5C4HWeV6IymjiM7+3YF7e+W0z7CZwVTSfs84tyqw+ygx/blRWEVi7/
	 l4H1y8UZ0mp+NN6D0iLU54Ffo8vJVyuVfO/ccnD1VroS4dGDCvjCsTvmyuojAtWdEWDk3
	 4qyuW+swkaKLiOB2b3D2FW+h2rh1EG5owK5DYlj8GEPUHvXkUhkYXHWWJisaB0amy63tQ
	 hCph/I18XrN100qajyg3uDvDGqo7CylfzazlDP2RqX/OAGunksSoZ/6qp5hwREdLLrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796691978;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=j60L63TpSQiZPEGmDwcm+F1AS7vcqj2nr2w5TpbvFhc=;
	b=dybcKpmx8crPwjcm2bTVPZTKjcbB63Wxs+W6dXmrYdzo9AUI4u6D+f08p+18gp3Nzw2p
	 WFE1iJNZVmnx3J8bX+n3kKmo1fz5DyBYJFrflkck6UYVBkszAlqRRJUplPt/viNEHfmSq
	 +rUZaULLjTUiGpMPwN30bTZyvFcr6+I25nZ9mkCKWs5MNaJxJn7DaqqTiosY3MIp9v2CK
	 rCzQxfWkT9aC1l4N7vv/DSsuW7VnZ/REUnDlXf9qgo+Mu8ZgNbkFxuow8DkHb5hFOL86E
	 QInk0dvceDeh6eoXuh21JiLTiejZXTNfQXL0q/iset4JBCO5ksdyIDKGfnh7mHCyScw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796691978;
	bh=j60L63TpSQiZPEGmDwcm+F1AS7vcqj2nr2w5TpbvFhc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Rf66aO1W0SsRV4kECl5WmfqSPJpPFtyKTMeSrXlt10uNMoVXtl1bMQWZclA30XLRo
	 IGFGAHNZP0U14lp81yCSGcu8F+ZeMdLb+duUBzeLgCuSl23p9b3VMMQEgjW8ru+BRD
	 O9oHXrRE/Uw9MibkCH6VTX3O9D4PZXQJsiZcq6Ub5SN1yDJcVWFiB9PFyxS43GDiAn
	 Lfd/8Gu14klrNWs//2qVfWH1lQ7w+zMSZTsLjRoZfGK8IfhGGNtRQ33xdCJHBoMVx3
	 UZmm0T5BhquA5QK5+Oc1MRtxFEgcR6IR4xAXMMzMriUXVmpYvsi1xYk6LA9f+W9WEd
	 1R1JQ+3opFESw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B23E940663;
	Tue,  8 Dec 2026 01:06:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 62B38109A
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 01:06:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5347680FAC
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 01:06:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r_KVP53lOLis for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 01:06:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6935F80FAB
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::230"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::230; helo=mail-lj1-x230.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=wp6o3xEM
Received: from mail-lj1-x230.google.com (mail-lj1-x230.google.com
 [IPv6:2a00:1450:4864:20::230])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6935F80FAB
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 01:06:14 +0000 (UTC)
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-3b00573377eso23791081fa.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 17:06:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796691973; x=1797296773;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=j60L63TpSQiZPEGmDwcm+F1AS7vcqj2nr2w5TpbvFhc=;
 b=wp6o3xEMvnfLrk31DQNtvx2ahIbVrNZiztn0jW36mRCeDc0qnKRTFkYFl08lQrvog2
 cWEAF1QP2yL13ntUFcVvPOjeikwqrr2QCq+nfB0bKGclbYXd9Pop9IWpDIItGNCdc0kS
 cxtSxjduaR99d5ErMg5lentIGIxWfyoVxuQamn0yYTJAOB/KwwEzXJr0s8P+jcLAu9IA
 rx+VdbX7tdls9hIbZsSzwt+UfK3CM0+1GcB5Rl5H2SHsr7y/agfM+zkTa0aVkB7qaGox
 X2OHLCJc/2GXkwswPp+z+qvbtEP8D+OZGwyq48XJzwbEjRbeBfmqaRfpXL6XWXEH5NHG
 O4TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796691973; x=1797296773;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=j60L63TpSQiZPEGmDwcm+F1AS7vcqj2nr2w5TpbvFhc=;
 b=aFQiVUEEXNzhaLa3N3BkB4RpGBnnPTalyZaLkfiFMyUGYdclXpEHPrH8M9eQV1ugzt
 /Z+7v+F2lE6VcEzEWC2Z7ZSuIDVbzNPP1E1d53WVoMD5yZzttkY1j7F27g0mHzlf8/uE
 D9KXBtGuVcItV1/5HyvTGAFGz+ytBUnFveJH5SILJg1c4opoD3GauIrWsxpemns75uJ+
 EqWTJTlye/fzf6qTf3uPXfHIyLIwjdkRix2T9xMgI1eo8xWErBg+OeY7v1BQxW/Ehqfx
 8SBy0p90clzXLH57h5/tnh9UIYkAI33Ah8VJRUukcSxdzlQdTMY+FlQzQWO/byER7C+v
 SN/Q==
X-Forwarded-Encrypted: i=1;
 AL+hErExnsSYelU48hKFsTAezIsC+yVAuoSpUJIjrATNP1/lE6mAPnE0DfSoKC2/u8jh8bxpT+Wv09k=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEbm744RvgXo6Xm1ct5hMfQu6LngS1QCG2DTdnYRAnKKsLMIItc
 8+BghCnKR2RNbohS8LLu29u0I0XXLUxxX8UPM59i8dGPOhvCOl0ZUcMXIlb3GrTdpj3CBX2sjZd
 p5YaYTjrvv+XtZKVg/uCJwoZteDdx2K4=
X-Gm-Gg: AZFdTZf3umXH4GHc+x4Ba32C/vVnq0uA6uhvUwJLAoJMa4UnBIpIHREcElwa2YsmXQY
 KnTydrr95LMAF5JMD4t0kjGkDSgUxcr95DZeNrJE6AZf02D+yT1MVR/82C05F/TUcjz2ux5bFYL
 rRaBJ4lmpExEVfdO7xuN1bd5P33XxCUdT5kF0sPZ+OQ4YIS310ImYN+Fk25gHZZrXe33CjzZnGd
 APQ0Daq/betUQscTEYVz0403dFChh3Xv1gbFoRkM/+srJZsUDjHZIQy2nvrl9x1oCs5z6O5xMn4
 uhry2ByRsvPPzZmmscr+EMFaWRS30uMiBZ/2CpJFgUXLOOawC5GsfMiaCWSivDM1GiZ7WdVc79J
 BoMN5s+dS7xbpl1Tc7maTPMcgooCx1l41rH8PS4GpResDqo1fwpBj9JuaICJngKl6MaLOD83Qt/
 lz9L18jhDFjNs/tUuYEmdwpPq00Q==
X-Received: by 2002:a05:6512:2529:b0:5bf:ce1f:674d with SMTP id
 2adb3069b0e04-5c3861669b6mr2947815e87.15.1796691972550; Mon, 07 Dec 2026
 17:06:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204104553.791059-1-ye.li@oss.nxp.com>
 <CAOMZO5AkdmHpCrQ6fnTti-yPwenvNq=eVFJ3=rB7f4k-TT3oSA@mail.gmail.com>
 <axdGEKqdHanBaLF4@nxa18884-linux-1.ap.freescale.net>
In-Reply-To: <axdGEKqdHanBaLF4@nxa18884-linux-1.ap.freescale.net>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 7 Dec 2026 22:06:00 -0300
X-Gm-Features: Aa3M54otFDKFqxq0ErUWgFgFLTgV3DBVERfdoqV3HXh_sfdsvUswqbVKVCpqbIk
Message-ID: <CAOMZO5AuguwS+0Bqt4T+gsTsOXeqeRiOun4_aB=+Uj5Y2=7JLA@mail.gmail.com>
Subject: Re: [PATCH 1/3] spi: fsl_lpspi: Add NXP LPSPI controller support
To: Peng Fan <peng.fan@oss.nxp.com>
Cc: ye.li@oss.nxp.com, u-boot@lists.u-boot-project.org, peng.fan@nxp.com, 
 uboot-imx@nxp.com, alice.guo@nxp.com, ye.li@nxp.com, carlos.song@nxp.com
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Peng,

On Mon, Dec 7, 2026 at 8:53=E2=80=AFPM Peng Fan <peng.fan@oss.nxp.com> wrot=
e:

> I see the patches are delegated to me. Will you handle the patchset?

Please handle this series. Thanks
