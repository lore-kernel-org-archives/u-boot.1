Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83DF606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 18:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aP+tpKUx;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=G60iQyLX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8A4FF6069F;
	Fri, 11 Dec 2026 18:35:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o4czDSr5F9B0; Fri, 11 Dec 2026 18:35:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C56E760A6F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797014113;
	b=qT6LBbHTLHh/nWEZhFurj3FT0z6wFcmmD0sHguveFz4d+7Y/uWpys4lmxmS8A2sstpFr
	 sHri8xffr0xvrFaRlwRUWRH6UgEGvTSGt8Yh3cnhcVOGvYdOqE02Bd6vMbjkGgcAw2iGC
	 eDIvCOmI657de651mjAOfUSPfTkNf8pf9cf/7AUM4TbM+q/qz/EBrpFg2PJhzKEbYh80/
	 Qx1wlB8KznVc+FG9krLa9Ea3TTYOZB9tMqgvPPeZQfHa8vFUinniEMnxvCKaQDR0KSoMR
	 RxqwlY9X77i9zeN4QFVPDDSwJ6OUWxkT+fPfPgoqxo8zOdtCBtAy6lRWhyw6YMC4baQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797014113;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=sgoAwqcWL15WcmufWP87LI0qQsZzljLiqodsHjxVsKs=;
	b=Y94O/eLm2Mg1bikysOysLdu4Ev38kkMenQiPySLIveoYuRt7XpGmBk00oipMK/RIlV8T
	 sa5I4ZP24k2OiTZlNEgRamuhyHp1uPSMmSR3LTxgyid3PbBs/gHjsI6GWGbTqO6sn9sad
	 ODYzvznYXI6VV2F9IOr9ivkxiOBaAn8H4eojfw7sCzxCxDaT3tLQAPDe3dzGSkN0pQE1N
	 BnPIxBYmFj7JasWzlRpbE8b4pZ16sVO6beLz3GGWrdwoTl9t/eLnTGSN7YxChH0MEoaEg
	 IH0UAl4jsfiCCxcMooQkWoZdgkxZDu+NXflLb3rbi9NFAE4ZrXXPRDP0BYiHHk4xJSA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797014113;
	bh=sgoAwqcWL15WcmufWP87LI0qQsZzljLiqodsHjxVsKs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aP+tpKUxrtCKi+zAF4DDDZ6ECITRCZFgvsWpTDk5Q+zVaS22QB/rzcuZGoCUzJGyp
	 absNKq8sfSJTOZP/fRkF7hSEZGODFYlWAWYXVCXlM2m0zep8E9h2S1VcOacUoqD1xJ
	 eWVTcPWVd9D2Ba9q42kzL/SyhQlsyK5X3hhRvmn2hkPz34X+2IPvhV/4Si36k3TrNe
	 oqqBCRlVVFtepkN12q2G37yGbY90LcBuqYCITf7/c/9yMmppQQ6s1W8k/P0mOGZA+A
	 3Tft76InQnmSvpHNKursXs+xQBwECU2R8FsZGewXU5KWNOTXNF/5YCAkfIzqPlrlES
	 /Yha9MZ7u9o8Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C56E760A6F;
	Fri, 11 Dec 2026 18:35:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 71016111
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 18:35:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5737140C2D
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 18:35:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jRzo1BEKmE9k for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 18:35:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 430D540BC4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=212.27.42.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.4;
 helo=smtp4-g21.free.fr; envelope-from=vjardin@free.fr; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr
 header.a=rsa-sha256 header.s=smtp-20201208 header.b=G60iQyLX
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 430D540BC4
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 18:35:10 +0000 (UTC)
Received: from L30177.local (unknown [78.242.189.85])
 (Authenticated sender: vjardin@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPSA id 5E0ED19F576;
 Fri, 11 Dec 2026 19:35:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1797014108;
 bh=HoHj6Xz8j4mlN0fvAmkdHDRFy5Rhz8I+aHNuJz9dwpg=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=G60iQyLX+jDtjMTb0GGowHB5DerXFgu2i9ATpa+RjAyb+8XaxdY3BvvHS7VvROejl
 L1dKMeQKseaxT6uEXRHpmeLPRiRHHfPwCBP7mfdvBERfsNVkosIt58kPFQh8SyJpOQ
 YyAnhTivc6yYl3cEh7ylqfbUPwSFEiX7BGsTpOrfNDDJMR8OzWmAClJrlHwpRYkuKn
 B71Nc2xKntPaYTrjzS/RfDCBkHGkstwee1v5Z8BMZEdpbZr26rGZACtBvbgBMvaI+8
 a/Ys1cRH4M1qfYdpWPy9MWdmFkZ/3ZVsJvUioupefzxeFRxb7UbKXtKoKE6uzeODtd
 /jBZtNUkv8UHQ==
Date: Fri, 11 Dec 2026 19:34:59 +0100
From: Vincent Jardin <vjardin@free.fr>
To: Vladimir Oltean <vladimir.oltean@nxp.com>
Cc: u-boot@lists.u-boot-project.org, Fabio Estevam <festevam@gmail.com>,
 Tom Rini <trini@konsulko.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>
Subject: Re: [PATCH] pinctrl: nxp: add the Layerscape RCW pad-mux driver
Message-ID: <axxCUzi7XR0IZBj4@L30177.local>
References: <20261211095706.3622640-1-vjardin@free.fr>
 <axv0MNGq94WVHEEb@lxl00025.wbi.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axv0MNGq94WVHEEb@lxl00025.wbi.nxp.com>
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

Hi Vladimir,

Le 11/12/26 15:02, Vladimir Oltean a écrit :
> On Fri, Dec 11, 2026 at 10:57:06AM +0100, Vincent Jardin wrote:
> > U-Boot gets the node with the dts/upstream sync that carries them.
> 
> Who does this sync for LX2160A?

Currently, nobody

dts/upstream is synced as a whole from devicetree-rebasing at each
kernel release, Tom did it, but not for the LX2160A board:
the RDB, the QDS, the LX2162A-QDS and the Nodebox v3
still use the file arch/arm/dts/fsl-lx2160a.dtsi.

This dts file is maintained by hand and it has neither the pinctrl-single
node of Linux nor a dcfg node.

So the sync gives the node only to a board with OF_UPSTREAM, for instance
LS1028A/sl28 or the LS1088A/Ten64.

Next, once this pinctrl is into uboot, there could be 2 options:
 a- add the dcfg node, with its DCSR reg and the pinctrl child, to
    arch/arm/dts/fsl-lx2160a.dtsi, following the Linux binding !

 b- move the boards to OF_UPSTREAM

I do prefer b- once this serie will be merged.

thank you,
  Vincent
