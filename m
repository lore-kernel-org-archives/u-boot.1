Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B08F606A329
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dAAT5Y4/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dviCKMkU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 251108213C;
	Thu, 17 Dec 2026 08:01:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WOY-8YpkVknX; Thu, 17 Dec 2026 08:01:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 401EB820DC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797494460;
	b=d8nJ0BZ0URX1oUU7A1YyrgJChYHvuQCbWO2ErBYDQyxLJVRMO86/pp26w67YgIq9ccGZ
	 BBHeTr2HmvKnniuJUtufxwyb0+U9k9By4LPD7PZ+RcDOenVMx+Rfmhhca+C8uinD+U63e
	 FE2DJtJdO7thkPI0qEe6QPSAolsvAdkgHV1s76NY2/nEEEAHH3qPPquGqeoa2gIAzb5jP
	 MJTM0Ejca8iJ1mg23C3sakFDn4NCRg/eoV/ur5uZnoNsn/J617OIzmNVBmI1SpiRPniSu
	 OzfILOcrEKQTtXJQKgiRi5bLk4klMdVTx+bGpjAfOrAqVHIZQYarZoACNwHJJU1Acdg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797494460;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=1VPtssy/MOS/BCH008vtv8hvQyXuJAQ2LquInzQ8aAg=;
	b=bzeb1oBbVp2Jss7AwntVtY2+d1GRS0iGTmQf2lq23UFB8g4YihVpiHIMPZMOmU2Opseh
	 HxWmBoiczR6xoruXNgN10g+LEtHXRDSvOsFDmcqHm7B6zfKbaNPgeLaSUPBAZD0aBpP78
	 +aoyoLVSoPZfZpohzfJ4GaUuDuQ1SlQsXY+OOj5qJBKd7RRcAGvIWCPxIQ4lxSoewPU6K
	 pz37Zwhh/fi6ke+LNl7PIdx0MuDS5cu/5acBl1be9f4t8+6Ij/nMXIC3N2jnZa/xqbbsL
	 eRtMuIqrjJf2TTbpGfAR0+Oa/kAP6BbgrbQs5TlAWsOAL0bwnnDZiN6nhO86F+uwLkw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797494460;
	bh=1VPtssy/MOS/BCH008vtv8hvQyXuJAQ2LquInzQ8aAg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dAAT5Y4/R4bZA36bDUPHUDj8lLYw6gygssXkfJktu5wopOygYnpo8HxTlYwpD108r
	 xjlKfveodeERDYyGjmkncRgCI+53OOGGpvylb0ljJPeNK4SlH4FdOCpdkRcko/qI3z
	 Ikn/iQatdCWWnurZVsu1B48LvN2XwvRuMQBh5IHXtSvXtzoUz7BcQ8oOz8GWeAxkcw
	 YRDJlB1Umkk57JR6l7NAO0FdElDuuiW7UjQzXFju8lBXnhG1yYAfIpCe1oqBZ3DbFO
	 9whjeirQGp+Vwe1PrnxqNlVkb/eNthc/PZNUtEBC620yQ2dsUquPqEb4OYMEQlZd2x
	 xX7j/xJ5G6tqw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 401EB820DC;
	Thu, 17 Dec 2026 08:01:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4AF69111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:00:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2FC8B60ED7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:00:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CxOa91P6qEZ3 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:00:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DAF6C60B5D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=dviCKMkU
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DAF6C60B5D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:00:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7A4D24403B;
 Thu, 17 Dec 2026 08:00:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE1C01F00936;
 Thu, 17 Dec 2026 08:00:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797494456;
 bh=1VPtssy/MOS/BCH008vtv8hvQyXuJAQ2LquInzQ8aAg=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=dviCKMkU04MBVqr8thmgMIhFLsuqO64rWA4BrxPoJar0PwmRyS/m27+4vUBMos2rN
 prIqmvFyPCcadlED3nijq7DdMhGD0k9/qZLnNed5V9wj1BNcnajf5lA8hSUKcckJK/
 rpJOC/JiQvsdd5Km0EfdG5KWrqbUOwDsBmFs9zJTKbUa8bji6z3Wa+YQ0YHzBfJtho
 RJLKQyMqZbTlTWyFs/YKtg87TDVd4+1ylKyzSlXF3bp6k0pgOA/b6/vGVxPTWEvSoP
 sLpbCh8A13aRSXXUZLaP2c2aszljqkkJHL2DMMT8xx+J9p/gYff5vx+Xk7YpO/t3JI
 eeNf6naH1E1VA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 3/3] board: qualcomm: add Arduino VENTUNO Q support
From: Sumit Garg <sumit.garg@kernel.org>
To: Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, 
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>, 
 Pavan Kondeti <pavan.kondeti@oss.qualcomm.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
In-Reply-To: <20261203-monaco-ventuno-q-v3-3-a244055e5e5d@oss.qualcomm.com>
References: <20261203-monaco-ventuno-q-v3-0-a244055e5e5d@oss.qualcomm.com>
 <20261203-monaco-ventuno-q-v3-3-a244055e5e5d@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:30:40 +0530
Message-Id: <179749444054.26825.1956663814201866392.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=908;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=d7ObLytPRi02GvRDXZA+wKNaTEQj7KyEEO9HdQYMSxA=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVp60+YHh5qm9u8KxT33atOv9L4fdcnU/n93CK8FjtZ
 LV1cZy7vaOUhUGMi0FWTJEl9eu3aduE/tWGWp3ggZnDygQyhIGLUwAmEryKkeHysjUcD7k7XNfF
 mnJf14myXTfd/HfV7ovSUofYbv8KTbrB8IdXzjOnyjM2udOoUXfqKZGkXH67n0Ln2R3DA2ee3GI
 pxAMA
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The Arduino VENTUNO Q (QCS8275) runs U-Boot at EL2 as BL33 after TF-A
> and OP-TEE. qcom_defconfig with tfa-optee.config already carries the
> drivers it needs; what the board adds is its device tree and the move
> to a Cortex-A55, so that Linux brings up all eight cores.
> 
> U-Boot takes the RAM banks from SMEM, which do not exclude the boot
> firmware carve-outs. Rather than a board memory node, they come from
> the reserved-memory nodes that "arm64: dts: qcom: monaco: reserve
> firmware carve-outs" adds to the Linux monaco.dtsi, with the
> dts/upstream sync that carries it. Until then U-Boot reports them to
> the OS as RAM, and only a kernel booted with a DT that has that change
> keeps out of them.
> 
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
