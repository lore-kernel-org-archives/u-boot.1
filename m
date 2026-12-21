Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7A0607F8EB
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 17:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rGA1rFDx;
	dkim=pass (2048-bit key, unprotected) header.d=matheusmbar.com header.i=@matheusmbar.com header.a=rsa-sha256 header.s=fm1 header.b=dLYv/5pn;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hTOBAzIl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 933C580D81;
	Mon, 21 Dec 2026 17:35:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JOGPU6mlGTjC; Mon, 21 Dec 2026 17:35:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 00C3880D84
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797874525;
	b=MowB1kh7eEPwiJyVyHAcnpHbmXSQNKlqElMd5pOplr2j1m7Ps986bXkYl+tWb5DLEqMt
	 Kaxn5wsNntFkn3BhleVb/YSQD07pPI+ml1FumgRXYarNC7l2ol/jKqL0b1KphssT3wmnZ
	 DRWPdaA6fgzLmrGFcfmZHf2TLnbKTT/tovzb1ZEvdCdfvLsBrqHrqYh64s9VsLKaTssEg
	 U70wqTbjWd71iEzC37WOABYXZKzQ9skKC14iORvu7nRuHE2VxxiNjZ2yS4Wgyz0vfBkLQ
	 2McG595y+/Nc+luQt+uLpEd6oxsEAicvrm/ZzdRxtSGpz9LFQ+FngzEC1VxELcCSSmA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797874525;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:Received:DKIM-Signature:DKIM-Signature:X-DKIM2-Info:
	 DKIM2-Signature:X-DKIM2-Info:Message-Instance:X-ME-Sender:
	 X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gZ+cDS+WE0hwF0w/WnUGOZZ0txdQiuoQFWoTsyKipOA=;
	b=XYHpMn0d3NwkVqt1a9vK3KWah6hwiapdwOHLunL/ZHq7ktiht63j7rwWJqyONlEaSzD1
	 szz8a3HyQEnBelANsrDUPJeGLbEFQgIlUQFCsme/7qEF455T1LS09yfxr4Lc/eF6gp7iK
	 xOViT/r6Ia+EL1gZlDrUSvpQ/R644u01eQV2Qj5lFvOEuMzkvnV9hi6GpBSNm/c03WZ9W
	 +8ZNNvdL5ikWCZC5f0Ro3QTHZNiRptaGDHB3vS3VIX6rxpj3G7M04n/KvWgP7iMSlYhHr
	 ZzBF3RMtR/TwQiVaGzaYL59mQT6JmO7Zf1IGomkJMF5Vpkryrj+QrXslCkiLgm07yew==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797874525;
	bh=gZ+cDS+WE0hwF0w/WnUGOZZ0txdQiuoQFWoTsyKipOA=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=rGA1rFDxIpvUpxSlw9UVo+qoobND/EXwfIU93RMauub4ebG2CzqgWd9QBZpruSa56
	 YA5RCe3uios2B/bNnQD3JTipJuB0LLd2fBsbmN4SO8I9YDGFF0YvgZsFwCDAoaI1+r
	 EIjMFNpSpml2U6PEgBg7IYS8/EYqbwAhtBOoD0SItxSrwUh6p18/Ye2TmAms5TJ5UG
	 eQ64GwKv4tWZBTqcwgNmOy7qZ61J/kBPoiQfhEda6Wdrk7F8Mdhsgk94ZzX5+CC6la
	 mR1wG/+sFREukJupLtWFB+n7WtdN5BKNJPfKaXltX5ZlEUEllq7qif6O4BW2Bryx6D
	 uDY8SSOvkxA4g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 00C3880D84;
	Mon, 21 Dec 2026 17:35:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E9DE12F5
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 17:16:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DB849606A6
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 17:16:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kf8k13tQNnkX for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 17:16:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7325160698
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=202.12.124.154
X-Greylist: delayed 514 seconds by postgrey-1.37 at util1.osuosl.org;
 Mon, 21 Dec 2026 17:16:31 UTC
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=matheusmbar.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=matheusmbar.com
 header.i=@matheusmbar.com header.a=rsa-sha256 header.s=fm1 header.b=dLYv/5pn; 
 dkim=pass (2048-bit key,
 unprotected) header.d=messagingengine.com header.i=@messagingengine.com
 header.a=rsa-sha256 header.s=fm1 header.b=hTOBAzIl
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=202.12.124.154;
 helo=fhigh-b3-smtp.messagingengine.com; envelope-from=code@matheusmbar.com;
 receiver=<UNKNOWN> 
Received: from fhigh-b3-smtp.messagingengine.com
 (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7325160698
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 17:16:31 +0000 (UTC)
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
 by mailfhigh.stl.internal (Postfix) with ESMTP id 5A2AA7A015F
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 12:07:56 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-05.internal (MEProxy); Mon, 21 Dec 2026 12:07:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=matheusmbar.com;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:message-id:mime-version
 :reply-to:subject:subject:to:to; s=fm1; t=1797872875; x=
 1797959275; bh=gZ+cDS+WE0hwF0w/WnUGOZZ0txdQiuoQFWoTsyKipOA=; b=d
 LYv/5pnSC6Zib6SQcM5l1FJOtJoe669d7Fvrctzd5ARwlBQMM4ItKJUfb1MrHWD1
 hOC28mehc5Bf5QIYpyfyHOQtODetJL6C8k+zWmelCwruqEuCUTtsVeiMUtKidMLQ
 6odMjI1vvt3s3tQ9/g8tB9ZLE5FJrc1sqyBBoOxBP2wUbOzNODvP/CBPMjlaR81u
 0LL9idodW+kT/CJQQk+dGnq7UkZxcbtRQQtJ1SG20pa7TfBJrvM63gef+6lgNOXd
 4UNZwztp7/Cr+vWvlzD0pxCuAHC0IPoRw+E0ki97BOVjIpEUYMl9EIH19R6m1E45
 93y1Ip/D/TnYcSlyOh0mQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:message-id:mime-version:reply-to:subject
 :subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm1; t=1797872875; x=1797959275; bh=gZ+cDS+WE0hwF0w/WnUGOZZ0txdQ
 iuoQFWoTsyKipOA=; b=hTOBAzIlCdp3MMW6lP5TmPK/BKc3sTzGaqLK8wYwbDOT
 YopaJwzCEyhd4kDsMJVcKcSg2C5JUL9bex7yp2gGzJ8xFBH/UWf/7WPh98Agu4gl
 epXXSKCx8r7H0SfG/CMf7K6yFc5cV2tPgJBgifrFMDIjMEI6Nj5P0qOQ4vuKTvxv
 5XpL6N7Zqzb4y3GrPWxS7CAnsYqWmPoyhMSFs7y0FcEBUHUGHzwhyiOF7nkBWZZh
 ou6qOu7k9n15d1fVpoNJAS/w0/+N0KfyKswOdytHH0jleQSQukhyFm04LlL2E0Ds
 bonpfu5tBoW8epRYZ6xAIMdMs3WR1nKquM2PilzzAw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=matheusmbar.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797872875; d=matheusmbar.com;
 mf=PGNvZGVAbWF0aGV1c21iYXIuY29tPg==;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+;
 s=fm1:rsa-sha256:hU/PS7LNVaudayY1WmdIpxXw6gz3pqE3dPRRjxdHMULYDsc
 uwEmZVSb1VcrlU2rQF5faSEUhmBFIRfxjb+4tiuSiNwAylU7MQEe9ktWfXyUOF0W
 R0Mjc1M/J8sTs1LUXBUHva38Nk1MRlLD2tlLI7ckKOCuv7MNI4SzrFcmtrZRjORK
 1T3j7K54s3criiqqTgB1ak9c+ZUG6XUqIHq9cgVmQ/ZN6Tx5RiF3G8sBISg/JmKt
 FNU+yhG1vMcT4tCaHmxcCr5DrdWnGrhna1jlkRtC/AzJqaBzFetGyaX0ZtiT3sEz
 9gXaT7vSyVTVd8TYJxrToG7KtQQXj0iW7qrVj7g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=10;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,message-id,mime-version,subject,to;
Message-Instance: m=1;
 h=sha256:y8179VittFgx1oCgLgLV8zn3rlFf7XDhjTEIZq6a5hA=:ReYbD1ESRVt8WLVbz2Z60GH8sgjsKRQiSbalACYxS3k=;
X-ME-Sender: <xms:6lwpa3Vp7vKNg5tTk-JUtblLHtbR6fwXTx2_0VgO9mADkNZnSnkI4g>
 <xme:6lwpa7dTISykxZYOCynLqWAvcWuiQ9n9rVSZmMzeW3exaAV-fVpll5Nk_w8oyQOt3
 vLXBjnebI8ezRlr0vAuULGr50bpK0ypzL3vh8WQ41GVjYTxHyLHSTQoKQ>
X-ME-Received: <xmr:6lwpa-71LqOOo9CoVRkrUomAU3vrohLh08ii2IDNavC0Qejbt0DkgUZcIATSGJMul2YV6fp4Vp7i4CCth5JF3jEuOdFn4U1_>
X-ME-Proxy-Cause: dmFkZTFwctEl65/BEFaxu2j63sd2lba5fdlG2sQlRVBDGTsJaAStcyRz2FeQDXzNMGeSDE
 fbdPn/3KazFxYY+g85eKscc2WqWRkg9L/UOFLybUWgKOd7KNBf8uOa6q7jOH5pkKMhc2Gi
 g57NA90+M1lQjYyOVlOTCO4znZIaa4nfcLLMHs/TXx9vGlTCFt8F+AWgv5hG+U5xar6Zks
 VqNyzS0iM0L9OHzI9V6JZ4v49yV/7NQ99aO57iL24nylPV+3kHgwpl8dV0MLP7SSCvh/w5
 o4baCjtRK+NNhOkNtXWXDmDSmdcZkVZLD3KV57dHaqTfpFjENPjoIwHfJ2cdhWVQ/RTcH2
 bewouISySGdzYBPWRxc2TLwhnvJeSZOwyn042+bTFR1U7PybZSw4K0uBkedIwg7hDRrS9J
 3HE3If6ClwRo968n9Yrgp7caai6bja/F2XbM7RVgMbQBUvqHHfa5/k1kZGa0FEsaSd0XSs
 GXhSOPEyV2JJMptSist5K29ZdTzP+++8/bf4fCcf82ia02A0fV7wzCUBxNlm5E/CztuHCd
 SHq9ZIFX6DrfZhsucTz0bd+MZCiMsvmp91zCNYeVOGAcMrPec9P9fHiYlZKVgmmJPsMip/
 C+4ml67MunDatpU1yHaBiJdocFmStocgbd76bVrBZwK/O6KJ9nPjaqkdrzeQ
X-ME-Proxy: <xmx:6lwpa2R0zRrWVwly6ABbaam1nTacMd3ksK4UarIAyFV_8Cg6wVtXJg>
 <xmx:61wpa5cfqH_Zs1afu9CGDEdADyyOh1VU-4x38PhE-cfALnVhsakOWw>
 <xmx:61wpa-Szhjhh8IUCkl9JQeChpsfm3CoZYyntJ1ye8EHjDGL2xccbfA>
 <xmx:61wpa6OR8661DWu8Prp6nx2F7pJ1NDBJKq8WbwT8MHUJG36yMIvExw>
 <xmx:61wpaylr57FrTwdABN39XE0cI_6VuHfxR307nUfocKgWroiy5C9I-ZG->
Feedback-ID: i91de4862:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 12:07:50 -0500 (EST)
From: Matheus Barbosa <code@matheusmbar.com>
Date: Mon, 21 Dec 2026 14:07:39 -0300
Subject: [PATCH] board: toradex: add initial support for OSM iMX91
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-add-osm-imx91-b-v1-1-07f58c3713c4@toradex.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/0XNTQ7CIBCG4as0rJ2kA/SHXsV0wcCgLGortI2J8
 e6iTXT5TjLP9xSZU+QshuopEu8xx/lWAk+VcFd7uzBEX1rIWrYosQXrPcx5gjg9DAKBkQ41Kep
 J16J8LYlDfHzF83h04vtW4PU4/t2hOtRawY4/VH0n8rYsc1oBGxUCt73WjR52/CyQzQxunqa4D
 hX30lKrHGEfjCUOnqVurDNd0zGi7LTxzlIQ4+v1BuVi8DvtAAAA
X-Change-ID: 20261216-add-osm-imx91-b-92c14b3b8b40
To: "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, linux-bsp@toradex.com, 
 u-boot@lists.u-boot-project.org
Cc: Matheus Barbosa <code@matheusmbar.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>, 
 Leonardo Costa <leonardo.costa@toradex.com>, 
 Stefan Eichenberger <stefan.eichenberger@toradex.com>, 
 Matheus Barbosa <matheus.barbosa@toradex.com>, 
 Antoine Gouby <antoine.gouby@toradex.com>, Joseph Guo <qijian.guo@nxp.com>, 
 Alice Guo <alice.guo@nxp.com>, Johan Jonker <jbx6244@gmail.com>, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
 Franz Schnyder <franz.schnyder@toradex.com>, 
 Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, Ye Li <ye.li@nxp.com>, 
 Joy Zou <joy.zou@nxp.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797872870; l=76924;
 i=matheus.barbosa@toradex.com; s=20261126; h=from:subject:message-id;
 bh=QM4Ytimq2yK/5uAVj75uAtBnFBzabW1IkHxAeZeop7E=;
 b=uvqhzIkNMr2ZELGNFhKb/C5lk3b68moKeYtTCTTHQMkz3eAdfzngeMBRPGx5FesTbkeb+NI1Y
 22UGtaK+ImzAUIVtlZdDTDbxSL/atOrS3WlQhtoY4pPg4oxrIUD7hzG
X-Developer-Key: i=matheus.barbosa@toradex.com; a=ed25519;
 pk=nbRbrhyVEeV4PdOEJwdbmmXZlxYfdmLcWcWWHCJsIbQ=
X-Mailman-Approved-At: Mon, 21 Dec 2026 17:35:23 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matheus Barbosa <matheus.barbosa@toradex.com>

Add initial U-Boot support for the Toradex OSM iMX91 SoM, mated with the
OSM Development Board.

The device tree files are copied from linux-next (next-20261217). The
board will be moved to OF_UPSTREAM once dts/upstream is synchronized
with a Linux version that includes them.

Link: https://www.toradex.com/computer-on-modules/osm-arm-family/nxp-imx91
Link: https://www.toradex.com/products/carrier-board/osm-development-board
Signed-off-by: Matheus Barbosa <matheus.barbosa@toradex.com>
---
This patch depends on the OSM iMX93 support patch, which adds the
shared DTSI files:
https://lore.kernel.org/all/20261218-v1-osm-imx93-add-support-v1-1-bed4b7bd030e@toradex.com/

checkpatch complains about lpddr4_timing.c but since it is auto-generated,
it is better to keep it as is.
---
 arch/arm/dts/imx91-toradex-osm-dev-u-boot.dtsi |    5 +
 arch/arm/dts/imx91-toradex-osm-dev.dts         |   22 +
 arch/arm/dts/imx91-toradex-osm.dtsi            |  303 ++++
 arch/arm/mach-imx/imx9/Kconfig                 |    6 +
 board/toradex/osm-imx91/Kconfig                |   36 +
 board/toradex/osm-imx91/MAINTAINERS            |   15 +
 board/toradex/osm-imx91/Makefile               |    9 +
 board/toradex/osm-imx91/lpddr4_timing.c        | 2000 ++++++++++++++++++++++++
 board/toradex/osm-imx91/osm-imx91.c            |   13 +
 board/toradex/osm-imx91/osm-imx91.env          |   21 +
 board/toradex/osm-imx91/spl.c                  |  107 ++
 configs/toradex-osm-imx91_defconfig            |  153 ++
 doc/board/toradex/index.rst                    |    1 +
 doc/board/toradex/osm-imx91.rst                |  116 ++
 include/configs/toradex-osm-imx91.h            |   17 +
 15 files changed, 2824 insertions(+)

diff --git a/arch/arm/dts/imx91-toradex-osm-dev-u-boot.dtsi b/arch/arm/dts/imx91-toradex-osm-dev-u-boot.dtsi
new file mode 100644
index 000000000000..525806221a9a
--- /dev/null
+++ b/arch/arm/dts/imx91-toradex-osm-dev-u-boot.dtsi
@@ -0,0 +1,5 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/* Copyright (c) Toradex */
+
+#include "imx91-u-boot.dtsi"
+#include "imx93-imx91-toradex-osm-dev-common-u-boot.dtsi"
diff --git a/arch/arm/dts/imx91-toradex-osm-dev.dts b/arch/arm/dts/imx91-toradex-osm-dev.dts
new file mode 100644
index 000000000000..ec5e701fb275
--- /dev/null
+++ b/arch/arm/dts/imx91-toradex-osm-dev.dts
@@ -0,0 +1,22 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * Toradex OSM iMX91 SoM on OSM Development carrier board
+ *
+ * https://www.toradex.com/computer-on-modules/osm-arm-family/nxp-imx91
+ * https://www.toradex.com/products/carrier-board/osm-development-board
+ */
+
+/dts-v1/;
+
+#include "imx91.dtsi"
+#include "imx91-toradex-osm.dtsi"
+#include "imx93-imx91-toradex-osm-dev-common.dtsi"
+
+/ {
+	model = "Toradex OSM iMX91 on OSM Development Board";
+	compatible = "toradex,osm-imx91-dev",
+		     "toradex,osm-imx91",
+		     "fsl,imx91";
+};
diff --git a/arch/arm/dts/imx91-toradex-osm.dtsi b/arch/arm/dts/imx91-toradex-osm.dtsi
new file mode 100644
index 000000000000..ee89e96ce1ba
--- /dev/null
+++ b/arch/arm/dts/imx91-toradex-osm.dtsi
@@ -0,0 +1,303 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * Toradex OSM iMX91 SoM
+ *
+ * https://www.toradex.com/computer-on-modules/osm-arm-family/nxp-imx91
+ */
+
+#include "imx91-pinfunc.h"
+#include "imx93-imx91-toradex-osm-common.dtsi"
+
+&iomuxc {
+	/* OSM CAN_A */
+	pinctrl_can_a: can1grp {
+		fsl,pins = <MX91_PAD_PDM_BIT_STREAM0__CAN1_RX	0x139e>, /* OSM AB17 */
+			   <MX91_PAD_PDM_CLK__CAN1_TX		0x139e>; /* OSM AC17 */
+	};
+
+	/* OSM CAN_B */
+	pinctrl_can_b: can2grp {
+		fsl,pins = <MX91_PAD_GPIO_IO25__CAN2_TX		0x139e>, /* OSM AC19 */
+			   <MX91_PAD_GPIO_IO27__CAN2_RX		0x139e>; /* OSM AB19 */
+	};
+
+	/* OSM CAM_MCK */
+	pinctrl_cam_mck: ccmclk1grp {
+		fsl,pins = <MX91_PAD_CCM_CLKO1__CCMSRCGPCMIX_CLKO1	0x51e>; /* OSM C2 */
+	};
+
+	/* OSM ETH_A RGMII */
+	pinctrl_eth_a: eqosgrp {
+		fsl,pins = <MX91_PAD_ENET1_RD0__ENET_QOS_RGMII_RD0			0x1fe>, /* OSM K15 */
+			   <MX91_PAD_ENET1_RD1__ENET_QOS_RGMII_RD1			0x1fe>, /* OSM L15 */
+			   <MX91_PAD_ENET1_RD2__ENET_QOS_RGMII_RD2			0x1fe>, /* OSM N15 */
+			   <MX91_PAD_ENET1_RD3__ENET_QOS_RGMII_RD3			0x1fe>, /* OSM P15 */
+			   <MX91_PAD_ENET1_RXC__ENET_QOS_RGMII_RXC			0x1fe>, /* OSM R15 */
+			   <MX91_PAD_ENET1_RX_CTL__ENET_QOS_RGMII_RX_CTL		0x1fe>, /* OSM M15 */
+			   <MX91_PAD_ENET1_TD0__ENET_QOS_RGMII_TD0			0x1fe>, /* OSM H15 */
+			   <MX91_PAD_ENET1_TD1__ENET1_RGMII_TD1				0x1fe>, /* OSM G15 */
+			   <MX91_PAD_ENET1_TD2__ENET_QOS_RGMII_TD2			0x1fe>, /* OSM H16 */
+			   <MX91_PAD_ENET1_TD3__ENET_QOS_RGMII_TD3			0x1fe>, /* OSM G16 */
+			   <MX91_PAD_ENET1_TXC__CCM_ENET_QOS_CLOCK_GENERATE_TX_CLK	0x1fe>, /* OSM J15 */
+			   <MX91_PAD_ENET1_TX_CTL__ENET_QOS_RGMII_TX_CTL		0x1fe>; /* OSM K16 */
+	};
+
+	/* OSM ETH_MDIO */
+	pinctrl_mdio: eqosmdiogrp {
+		fsl,pins = <MX91_PAD_ENET1_MDC__ENET1_MDC	0x1fe>, /* OSM T16 */
+			   <MX91_PAD_ENET1_MDIO__ENET_QOS_MDIO	0x1fe>; /* OSM T15 */
+	};
+
+	/* OSM ETH_B RGMII */
+	pinctrl_eth_b: fecgrp {
+		fsl,pins = <MX91_PAD_ENET2_RD0__ENET2_RGMII_RD0		0x1fe>, /* OSM J1 */
+			   <MX91_PAD_ENET2_RD1__ENET2_RGMII_RD1		0x1fe>, /* OSM K1 */
+			   <MX91_PAD_ENET2_RD2__ENET2_RGMII_RD2		0x1fe>, /* OSM M1 */
+			   <MX91_PAD_ENET2_RD3__ENET2_RGMII_RD3		0x1fe>, /* OSM N1 */
+			   <MX91_PAD_ENET2_RXC__ENET2_RGMII_RXC		0x1fe>, /* OSM P1 */
+			   <MX91_PAD_ENET2_RX_CTL__ENET2_RGMII_RX_CTL	0x1fe>, /* OSM L1 */
+			   <MX91_PAD_ENET2_TD0__ENET2_RGMII_TD0		0x1fe>, /* OSM G1 */
+			   <MX91_PAD_ENET2_TD1__ENET2_RGMII_TD1		0x1fe>, /* OSM F1 */
+			   <MX91_PAD_ENET2_TD2__ENET2_RGMII_TD2		0x1fe>, /* OSM G2 */
+			   <MX91_PAD_ENET2_TD3__ENET2_RGMII_TD3		0x1fe>, /* OSM F2 */
+			   <MX91_PAD_ENET2_TXC__ENET2_RGMII_TXC		0x1fe>, /* OSM H1 */
+			   <MX91_PAD_ENET2_TX_CTL__ENET2_RGMII_TX_CTL	0x1fe>; /* OSM J2 */
+	};
+
+	/* OSM SPI_B_CS as GPIO */
+	pinctrl_spi_b_cs0_gpio: gpio1io11grp {
+		fsl,pins = <MX91_PAD_SAI1_TXFS__GPIO1_IO11	0x139e>; /* OSM AA23 */
+	};
+
+	/* OSM GPIO_A_0 */
+	pinctrl_gpio_a0: gpio2io0grp {
+		fsl,pins = <MX91_PAD_GPIO_IO00__GPIO2_IO0	0x139e>; /* OSM D17 */
+	};
+
+	/* OSM GPIO_A_1 */
+	pinctrl_gpio_a1: gpio2io1grp {
+		fsl,pins = <MX91_PAD_GPIO_IO01__GPIO2_IO1	0x139e>; /* OSM E17 */
+	};
+
+	/* OSM GPIO_A_2 */
+	pinctrl_gpio_a2: gpio2io2grp {
+		fsl,pins = <MX91_PAD_GPIO_IO02__GPIO2_IO2	0x139e>; /* OSM F17 */
+	};
+
+	/* OSM GPIO_A_3 */
+	pinctrl_gpio_a3: gpio2io3grp {
+		fsl,pins = <MX91_PAD_GPIO_IO03__GPIO2_IO3	0x139e>; /* OSM G17 */
+	};
+
+	/* OSM SPI_A_CS0 as GPIO */
+	pinctrl_spi_a_cs0_gpio: gpio2io12grp {
+		fsl,pins = <MX91_PAD_GPIO_IO12__GPIO2_IO12	0x139e>; /* OSM Y15 */
+	};
+
+	/* OSM PWM_0 as GPIO */
+	pinctrl_pwm0_gpio: gpio2io21grp {
+		fsl,pins = <MX91_PAD_GPIO_IO21__GPIO2_IO21	0x139e>; /* OSM E18 */
+	};
+
+	/* OSM GPIO_A_4 */
+	pinctrl_gpio_a4: gpio2io22grp {
+		fsl,pins = <MX91_PAD_GPIO_IO22__GPIO2_IO22	0x139e>; /* OSM H17 */
+	};
+
+	/* OSM GPIO_A_5 */
+	pinctrl_gpio_a5: gpio2io24grp {
+		fsl,pins = <MX91_PAD_GPIO_IO24__GPIO2_IO24	0x139e>; /* OSM J17 */
+	};
+
+	/* On-module CTRL_INT# */
+	pinctrl_ctrl_int: gpio3io27grp {
+		fsl,pins = <MX91_PAD_CCM_CLKO2__GPIO3_IO27	0x139e>; /* CTRL_INT# */
+	};
+
+	/* OSM GPIO_A_6 */
+	pinctrl_gpio_a6: gpio4io14grp {
+		fsl,pins = <MX91_PAD_ENET2_MDC__GPIO4_IO14	0x139e>; /* OSM K17 */
+	};
+
+	/* OSM GPIO_A_7 */
+	pinctrl_gpio_a7: gpio4io15grp {
+		fsl,pins = <MX91_PAD_ENET2_MDIO__GPIO4_IO15	0x139e>; /* OSM L17 */
+	};
+
+	/* OSM I2C_B as GPIO */
+	pinctrl_i2c_b_gpio: lpi2c1gpiogrp {
+		fsl,pins = <MX91_PAD_I2C1_SCL__GPIO1_IO0	0x40000b9e>, /* OSM AA20 */
+			   <MX91_PAD_I2C1_SDA__GPIO1_IO1	0x40000b9e>; /* OSM AA21 */
+	};
+
+	/* OSM I2C_B */
+	pinctrl_i2c_b: lpi2c1grp {
+		fsl,pins = <MX91_PAD_I2C1_SCL__LPI2C1_SCL	0x40000b9e>, /* OSM AA20 */
+			   <MX91_PAD_I2C1_SDA__LPI2C1_SDA	0x40000b9e>; /* OSM AA21 */
+	};
+
+	/* On-module PMIC I2C as GPIO */
+	pinctrl_pmic_i2c_gpio: lpi2c2gpiogrp {
+		fsl,pins = <MX91_PAD_I2C2_SCL__GPIO1_IO2	0x40000b9e>, /* PMIC_I2C_SCL */
+			   <MX91_PAD_I2C2_SDA__GPIO1_IO3	0x40000b9e>; /* PMIC_I2C_SDA */
+	};
+
+	/* On-module PMIC I2C */
+	pinctrl_pmic_i2c: lpi2c2grp {
+		fsl,pins = <MX91_PAD_I2C2_SCL__LPI2C2_SCL	0x40000b9e>, /* PMIC_I2C_SCL */
+			   <MX91_PAD_I2C2_SDA__LPI2C2_SDA	0x40000b9e>; /* PMIC_I2C_SDA */
+	};
+
+	/* OSM I2C_A as GPIO */
+	pinctrl_i2c_a_gpio: lpi2c3gpiogrp {
+		fsl,pins = <MX91_PAD_GPIO_IO28__GPIO2_IO28	0x40000b9e>, /* OSM AA16 */
+			   <MX91_PAD_GPIO_IO29__GPIO2_IO29	0x40000b9e>; /* OSM AA15 */
+	};
+
+	/* OSM I2C_A */
+	pinctrl_i2c_a: lpi2c3grp {
+		fsl,pins = <MX91_PAD_GPIO_IO28__LPI2C3_SDA	0x40000b9e>, /* OSM AA16 */
+			   <MX91_PAD_GPIO_IO29__LPI2C3_SCL	0x40000b9e>; /* OSM AA15 */
+	};
+
+	/* OSM SPI_B */
+	pinctrl_spi_b: lpspi1grp {
+		fsl,pins = <MX91_PAD_SAI1_TXC__LPSPI1_SIN	0x139e>, /* OSM Y22 */
+			   <MX91_PAD_SAI1_TXD0__LPSPI1_SCK	0x139e>, /* OSM Y21 */
+			   <MX91_PAD_SAI1_RXD0__LPSPI1_SOUT	0x139e>; /* OSM Y23 */
+	};
+
+	/* OSM SPI_A */
+	pinctrl_spi_a: lpspi8grp {
+		fsl,pins = <MX91_PAD_GPIO_IO13__LPSPI8_SIN	0x139e>, /* OSM U15 */
+			   <MX91_PAD_GPIO_IO14__LPSPI8_SOUT	0x139e>, /* OSM V15 */
+			   <MX91_PAD_GPIO_IO15__LPSPI8_SCK	0x139e>; /* OSM U16 */
+	};
+
+	/* OSM UART_CON */
+	pinctrl_uart_con: lpuart1grp {
+		fsl,pins = <MX91_PAD_UART1_RXD__LPUART1_RX	0x39e>, /* OSM D22 */
+			   <MX91_PAD_UART1_TXD__LPUART1_TX	0x39e>; /* OSM D23 */
+	};
+
+	/* OSM UART_C */
+	pinctrl_uart_c: lpuart2grp {
+		fsl,pins = <MX91_PAD_UART2_RXD__LPUART2_RX	0x39e>, /* OSM A22 */
+			   <MX91_PAD_UART2_TXD__LPUART2_TX	0x39e>; /* OSM B23 */
+	};
+
+	/* OSM UART_A */
+	pinctrl_uart_a: lpuart6grp {
+		fsl,pins = <MX91_PAD_GPIO_IO04__LPUART6_TX	0x39e>, /* OSM B13 */
+			   <MX91_PAD_GPIO_IO05__LPUART6_RX	0x39e>, /* OSM A14 */
+			   <MX91_PAD_GPIO_IO06__LPUART6_CTS_B	0x39e>, /* OSM C14 */
+			   <MX91_PAD_GPIO_IO07__LPUART6_RTS_B	0x39e>; /* OSM C13 */
+	};
+
+	/* OSM UART_B */
+	pinctrl_uart_b: lpuart7grp {
+		fsl,pins = <MX91_PAD_GPIO_IO08__LPUART7_TX	0x39e>, /* OSM D13 */
+			   <MX91_PAD_GPIO_IO09__LPUART7_RX	0x39e>, /* OSM D14 */
+			   <MX91_PAD_GPIO_IO10__LPUART7_CTS_B	0x39e>, /* OSM D16 */
+			   <MX91_PAD_GPIO_IO11__LPUART7_RTS_B	0x39e>; /* OSM D15 */
+	};
+
+	/* OSM I2S_A */
+	pinctrl_i2s_a: sai3grp {
+		fsl,pins = <MX91_PAD_GPIO_IO16__SAI3_TX_BCLK	0x139e>, /* OSM W20 */
+			   <MX91_PAD_GPIO_IO19__SAI3_TX_DATA0	0x139e>, /* OSM W21 */
+			   <MX91_PAD_GPIO_IO20__SAI3_RX_DATA0	0x139e>, /* OSM V21 */
+			   <MX91_PAD_GPIO_IO26__SAI3_TX_SYNC	0x139e>; /* OSM W18 */
+	};
+
+	/* OSM I2S_MCLK */
+	pinctrl_i2s_a_mclk: sai3mclkgrp {
+		fsl,pins = <MX91_PAD_GPIO_IO17__SAI3_MCLK	0x31e>; /* OSM V18 */
+	};
+
+	/* OSM PWM_0 */
+	pinctrl_pwm0: tpm4ch1grp {
+		fsl,pins = <MX91_PAD_GPIO_IO21__TPM4_CH1	0x139e>; /* OSM E18 */
+	};
+
+	/* OSM PWM_1 */
+	pinctrl_pwm1: tpm5ch2grp {
+		fsl,pins = <MX91_PAD_GPIO_IO18__TPM5_CH2	0x139e>; /* OSM F18 */
+	};
+
+	/* OSM PWM_2 */
+	pinctrl_pwm2: tpm6ch1grp {
+		fsl,pins = <MX91_PAD_GPIO_IO23__TPM6_CH1	0x139e>; /* OSM G18 */
+	};
+
+	/* OSM USB_A_EN */
+	pinctrl_usb_a_en: usb1engrp {
+		fsl,pins = <MX91_PAD_CCM_CLKO3__GPIO4_IO28	0x139e>; /* OSM AC16 */
+	};
+
+	/* OSM USB_A_OC# */
+	pinctrl_usb_a_oc: usb1ocgrp {
+		fsl,pins = <MX91_PAD_CCM_CLKO4__GPIO4_IO29	0x139e>; /* OSM AC15 */
+	};
+
+	/* OSM USB_B_EN */
+	pinctrl_usb_b_en: usb2engrp {
+		fsl,pins = <MX91_PAD_PDM_BIT_STREAM1__GPIO1_IO10	0x139e>; /* OSM AC20 */
+	};
+
+	/* On-module eMMC */
+	pinctrl_emmc: usdhc1grp {
+		fsl,pins = <MX91_PAD_SD1_CLK__USDHC1_CLK	0x5fe>,      /* eMMC_CLK    */
+			   <MX91_PAD_SD1_CMD__USDHC1_CMD	0x400013fe>, /* eMMC_CMD    */
+			   <MX91_PAD_SD1_DATA0__USDHC1_DATA0	0x400013fe>, /* eMMC_DATA0  */
+			   <MX91_PAD_SD1_DATA1__USDHC1_DATA1	0x400013fe>, /* eMMC_DATA1  */
+			   <MX91_PAD_SD1_DATA2__USDHC1_DATA2	0x400013fe>, /* eMMC_DATA2  */
+			   <MX91_PAD_SD1_DATA3__USDHC1_DATA3	0x400013fe>, /* eMMC_DATA3  */
+			   <MX91_PAD_SD1_DATA4__USDHC1_DATA4	0x400013fe>, /* eMMC_DATA4  */
+			   <MX91_PAD_SD1_DATA5__USDHC1_DATA5	0x400013fe>, /* eMMC_DATA5  */
+			   <MX91_PAD_SD1_DATA6__USDHC1_DATA6	0x400013fe>, /* eMMC_DATA6  */
+			   <MX91_PAD_SD1_DATA7__USDHC1_DATA7	0x400013fe>, /* eMMC_DATA7  */
+			   <MX91_PAD_SD1_STROBE__USDHC1_STROBE	0x1580>;     /* eMMC_STROBE */
+	};
+
+	/* OSM SDIO_A_CD# */
+	pinctrl_sdio_a_cd: usdhc2cdgrp {
+		fsl,pins = <MX91_PAD_SD2_CD_B__GPIO3_IO0	0x139e>; /* OSM J21 */
+	};
+
+	/* OSM SDIO_A */
+	pinctrl_sdio_a: usdhc2grp {
+		fsl,pins = <MX91_PAD_SD2_CLK__USDHC2_CLK	0x5fe>,      /* OSM F21 */
+			   <MX91_PAD_SD2_CMD__USDHC2_CMD	0x400013fe>, /* OSM E20 */
+			   <MX91_PAD_SD2_DATA0__USDHC2_DATA0	0x400013fe>, /* OSM G20 */
+			   <MX91_PAD_SD2_DATA1__USDHC2_DATA1	0x400013fe>, /* OSM G21 */
+			   <MX91_PAD_SD2_DATA2__USDHC2_DATA2	0x400013fe>, /* OSM H20 */
+			   <MX91_PAD_SD2_DATA3__USDHC2_DATA3	0x400013fe>; /* OSM H21 */
+	};
+
+	/* OSM SDIO_A_PWR_EN */
+	pinctrl_sdio_a_pwr_en: usdhc2pwrgrp {
+		fsl,pins = <MX91_PAD_SD2_RESET_B__GPIO3_IO7	0x139e>; /* OSM D21 */
+	};
+
+	/* On-module PMIC_SD_2_VSEL */
+	pinctrl_sdio_a_vsel: usdhc2vselgrp {
+		fsl,pins = <MX91_PAD_SD2_VSELECT__GPIO3_IO19	0x51e>; /* PMIC_SD_2_VSEL */
+	};
+
+	/* OSM SDIO_B */
+	pinctrl_sdio_b: usdhc3grp {
+		fsl,pins = <MX91_PAD_SD3_CLK__USDHC3_CLK	0x5fe>,      /* OSM K20 */
+			   <MX91_PAD_SD3_CMD__USDHC3_CMD	0x400013fe>, /* OSM K21 */
+			   <MX91_PAD_SD3_DATA0__USDHC3_DATA0	0x400013fe>, /* OSM L20 */
+			   <MX91_PAD_SD3_DATA1__USDHC3_DATA1	0x400013fe>, /* OSM L21 */
+			   <MX91_PAD_SD3_DATA2__USDHC3_DATA2	0x400013fe>, /* OSM M21 */
+			   <MX91_PAD_SD3_DATA3__USDHC3_DATA3	0x400013fe>; /* OSM N20 */
+	};
+
+	pinctrl_wdog: wdoggrp {
+		fsl,pins = <MX91_PAD_WDOG_ANY__WDOG1_WDOG_ANY 0x31e>; /* PMIC_WDOG_B */
+	};
+};
diff --git a/arch/arm/mach-imx/imx9/Kconfig b/arch/arm/mach-imx/imx9/Kconfig
index d9417126982f..e2d3702db59b 100644
--- a/arch/arm/mach-imx/imx9/Kconfig
+++ b/arch/arm/mach-imx/imx9/Kconfig
@@ -226,6 +226,11 @@ config TARGET_AQUILA_IMX95
 	select IMX95
 	imply OF_UPSTREAM
 
+config TARGET_TORADEX_OSM_IMX91
+	bool "Support Toradex OSM iMX91"
+	select IMX91
+	select IMX9_LPDDR4X
+
 config TARGET_TORADEX_OSM_IMX93
 	bool "Support Toradex OSM iMX93"
 	select IMX93
@@ -273,6 +278,7 @@ source "board/nxp/imx95_evk/Kconfig"
 source "board/nxp/imx95_navq/Kconfig"
 source "board/nxp/imx95_frdm/Kconfig"
 source "board/toradex/aquila-imx95/Kconfig"
+source "board/toradex/osm-imx91/Kconfig"
 source "board/toradex/osm-imx93/Kconfig"
 source "board/toradex/osm-imx95/Kconfig"
 source "board/toradex/smarc-imx95/Kconfig"
diff --git a/board/toradex/osm-imx91/Kconfig b/board/toradex/osm-imx91/Kconfig
new file mode 100644
index 000000000000..1af38fd1e541
--- /dev/null
+++ b/board/toradex/osm-imx91/Kconfig
@@ -0,0 +1,36 @@
+if TARGET_TORADEX_OSM_IMX91
+
+config SYS_BOARD
+	default "osm-imx91"
+
+config SYS_VENDOR
+	default "toradex"
+
+config SYS_CONFIG_NAME
+	default "toradex-osm-imx91"
+
+config TDX_CFG_BLOCK
+	default y
+
+config TDX_CFG_BLOCK_2ND_ETHADDR
+	default y
+
+config TDX_CFG_BLOCK_DEV
+	default "0"
+
+# Toradex config block in eMMC, at the end of 1st "boot sector"
+config TDX_CFG_BLOCK_OFFSET
+	default "-512"
+
+config TDX_CFG_BLOCK_PART
+	default "1"
+
+config TDX_HAVE_EEPROM_EXTRA
+	default y
+
+config TDX_HAVE_MMC
+	default y
+
+source "board/toradex/common/Kconfig"
+
+endif
diff --git a/board/toradex/osm-imx91/MAINTAINERS b/board/toradex/osm-imx91/MAINTAINERS
new file mode 100644
index 000000000000..c1b78ef46d9b
--- /dev/null
+++ b/board/toradex/osm-imx91/MAINTAINERS
@@ -0,0 +1,15 @@
+Toradex OSM iMX91
+F:	arch/arm/dts/imx91-toradex-osm.dtsi
+F:	arch/arm/dts/imx91-toradex-osm-dev.dts
+F:	arch/arm/dts/imx91-toradex-osm-dev-u-boot.dtsi
+F:	arch/arm/dts/imx93-imx91-toradex-osm-common.dtsi
+F:	arch/arm/dts/imx93-imx91-toradex-osm-dev-common.dtsi
+F:	arch/arm/dts/imx93-imx91-toradex-osm-dev-common-u-boot.dtsi
+F:	board/toradex/osm-imx91/
+F:	configs/toradex-osm-imx91_defconfig
+F:	doc/board/toradex/osm-imx91.rst
+F:	include/configs/toradex-osm-imx91.h
+M:	Francesco Dolcini <francesco.dolcini@toradex.com>
+L:	linux-bsp@toradex.com
+S:	Maintained
+W:	https://www.toradex.com/computer-on-modules/osm-arm-family/nxp-imx91
diff --git a/board/toradex/osm-imx91/Makefile b/board/toradex/osm-imx91/Makefile
new file mode 100644
index 000000000000..a919a85281db
--- /dev/null
+++ b/board/toradex/osm-imx91/Makefile
@@ -0,0 +1,9 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (c) Toradex
+
+obj-y += osm-imx91.o
+
+ifdef CONFIG_XPL_BUILD
+obj-y += spl.o
+obj-y += lpddr4_timing.o
+endif
diff --git a/board/toradex/osm-imx91/lpddr4_timing.c b/board/toradex/osm-imx91/lpddr4_timing.c
new file mode 100644
index 000000000000..f2ceeec9d01b
--- /dev/null
+++ b/board/toradex/osm-imx91/lpddr4_timing.c
@@ -0,0 +1,2000 @@
+/*
+ * Copyright 2026 NXP
+ *
+ * SPDX-License-Identifier: BSD-3-Clause
+ *
+ * Code generated with DDR Tool v4.2.0_2.5-.
+ * DDR PHY FW2022.01
+ * Part number: osm-imx91
+ */
+
+#include <linux/kernel.h>
+#include <asm/arch/ddr.h>
+
+/* Initialize DDRC registers */
+static struct dram_cfg_param ddr_ddrc_cfg[] = {
+    {0x4e300110, 0x44100001},
+    {0x4e300000, 0x8000ff},
+    {0x4e300008, 0x0},
+    {0x4e300080, 0x80000512},
+    {0x4e300084, 0x0},
+    {0x4e300114, 0x1002},
+    {0x4e300260, 0x80},
+    {0x4e300f04, 0x80},
+    {0x4e300800, 0x43b30002},
+    {0x4e300804, 0x1f1f1f1f},
+    {0x4e301000, 0x0},
+    {0x4e301240, 0x0},
+    {0x4e301244, 0x0},
+    {0x4e301248, 0x0},
+    {0x4e30124c, 0x0},
+    {0x4e301250, 0x0},
+    {0x4e301254, 0x0},
+    {0x4e301258, 0x0},
+    {0x4e30125c, 0x0},
+};
+
+/* dram fsp cfg */
+static struct dram_fsp_cfg ddr_dram_fsp_cfg[] = {
+    {
+        {
+            {0x4e300100, 0x135C2110},
+            {0x4e300104, 0xDA990011},
+            {0x4e300108, 0x636E08CC},
+            {0x4e30010C, 0x0061E070},
+            {0x4e300124, 0x12030000},
+            {0x4e300160, 0x0000B102},
+            {0x4e30016C, 0x31D00000},
+            {0x4e300170, 0x8B0B0608},
+            {0x4e300250, 0x0000001A},
+            {0x4e300254, 0x00DC00DC},
+            {0x4e300258, 0x00000008},
+            {0x4e30025C, 0x00000400},
+            {0x4e300300, 0x1633160D},
+            {0x4e300304, 0x00DC180C},
+            {0x4e300308, 0x0C3C0903},
+        },
+        {
+            {0x01, 0xC4},
+            {0x02, 0x24},
+            {0x03, 0x33},
+            {0x0b, 0x46},
+            {0x0c, 0x48},
+            {0x0e, 0x48},
+            {0x16, 0x04},
+        },
+        0,
+    },
+    {
+        {
+            {0x4e300100, 0x010D1100},
+            {0x4e300104, 0xDA55000A},
+            {0x4e300108, 0xBABAC068},
+            {0x4e30010C, 0x00610158},
+            {0x4e300124, 0x09030000},
+            {0x4e300160, 0x0000B102},
+            {0x4e30016C, 0x30400000},
+            {0x4e300170, 0x8A0A0508},
+            {0x4e300250, 0x0000000D},
+            {0x4e300254, 0x006A006A},
+            {0x4e300258, 0x00000008},
+            {0x4e30025C, 0x00000400},
+        },
+        {
+            {0x01, 0xA4},
+            {0x02, 0x52},
+            {0x03, 0x33},
+            {0x0b, 0x46},
+            {0x0c, 0x48},
+            {0x0e, 0x48},
+            {0x16, 0x04},
+        },
+        0,
+    },
+    {
+        {
+            {0x4e300100, 0x00061000},
+            {0x4e300104, 0xDA55000A},
+            {0x4e300108, 0x6E62FA48},
+            {0x4e30010C, 0x0031010D},
+            {0x4e300124, 0x04830000},
+            {0x4e300160, 0x0000B102},
+            {0x4e30016C, 0x30000000},
+            {0x4e300170, 0x89090408},
+            {0x4e300250, 0x00000007},
+            {0x4e300254, 0x00340034},
+            {0x4e300258, 0x00000008},
+            {0x4e30025C, 0x00000400},
+        },
+        {
+            {0x01, 0x94},
+            {0x02, 0x9},
+            {0x03, 0x33},
+            {0x0b, 0x46},
+            {0x0c, 0x48},
+            {0x0e, 0x48},
+            {0x16, 0x04},
+        },
+        1,
+    },
+
+};
+
+/* PHY Initialize Configuration */
+static struct dram_cfg_param ddr_ddrphy_cfg[] = {
+    {0x100a0, 0x0},
+    {0x100a1, 0x1},
+    {0x100a2, 0x3},
+    {0x100a3, 0x4},
+    {0x100a4, 0x6},
+    {0x100a5, 0x5},
+    {0x100a6, 0x7},
+    {0x100a7, 0x2},
+    {0x110a0, 0x0},
+    {0x110a1, 0x2},
+    {0x110a2, 0x4},
+    {0x110a3, 0x7},
+    {0x110a4, 0x6},
+    {0x110a5, 0x5},
+    {0x110a6, 0x3},
+    {0x110a7, 0x1},
+    {0x1005f, 0x1ff},
+    {0x1015f, 0x1ff},
+    {0x1105f, 0x1ff},
+    {0x1115f, 0x1ff},
+    {0x11005f, 0x1ff},
+    {0x11015f, 0x1ff},
+    {0x11105f, 0x1ff},
+    {0x11115f, 0x1ff},
+    {0x21005f, 0x1ff},
+    {0x21015f, 0x1ff},
+    {0x21105f, 0x1ff},
+    {0x21115f, 0x1ff},
+    {0x55, 0x1ff},
+    {0x1055, 0x1ff},
+    {0x2055, 0x1ff},
+    {0x200c5, 0xa},
+    {0x1200c5, 0x2},
+    {0x2200c5, 0x7},
+    {0x2002e, 0x2},
+    {0x12002e, 0x1},
+    {0x22002e, 0x2},
+    {0x90204, 0x0},
+    {0x190204, 0x0},
+    {0x290204, 0x0},
+    {0x20024, 0x1e3},
+    {0x2003a, 0x2},
+    {0x2007d, 0x212},
+    {0x2007c, 0x61},
+    {0x120024, 0x1e3},
+    {0x2003a, 0x2},
+    {0x12007d, 0x212},
+    {0x12007c, 0x61},
+    {0x220024, 0x1e3},
+    {0x2003a, 0x2},
+    {0x22007d, 0x212},
+    {0x22007c, 0x61},
+    {0x20056, 0x3},
+    {0x120056, 0x3},
+    {0x220056, 0x3},
+    {0x1004d, 0x600},
+    {0x1014d, 0x600},
+    {0x1104d, 0x600},
+    {0x1114d, 0x600},
+    {0x11004d, 0x600},
+    {0x11014d, 0x600},
+    {0x11104d, 0x600},
+    {0x11114d, 0x600},
+    {0x21004d, 0x600},
+    {0x21014d, 0x600},
+    {0x21104d, 0x600},
+    {0x21114d, 0x600},
+    {0x10049, 0xe3f},
+    {0x10149, 0xe3f},
+    {0x11049, 0xe3f},
+    {0x11149, 0xe3f},
+    {0x110049, 0xe3f},
+    {0x110149, 0xe3f},
+    {0x111049, 0xe3f},
+    {0x111149, 0xe3f},
+    {0x210049, 0xe3f},
+    {0x210149, 0xe3f},
+    {0x211049, 0xe3f},
+    {0x211149, 0xe3f},
+    {0x43, 0x7f},
+    {0x1043, 0x7f},
+    {0x2043, 0x7f},
+    {0x20018, 0x1},
+    {0x20075, 0x4},
+    {0x20050, 0x11},
+    {0x2009b, 0x2},
+    {0x20008, 0x258},
+    {0x120008, 0x12c},
+    {0x220008, 0x9c},
+    {0x20088, 0x9},
+    {0x200b2, 0x10c},
+    {0x10043, 0x5a1},
+    {0x10143, 0x5a1},
+    {0x11043, 0x5a1},
+    {0x11143, 0x5a1},
+    {0x1200b2, 0x10c},
+    {0x110043, 0x5a1},
+    {0x110143, 0x5a1},
+    {0x111043, 0x5a1},
+    {0x111143, 0x5a1},
+    {0x2200b2, 0x10c},
+    {0x210043, 0x5a1},
+    {0x210143, 0x5a1},
+    {0x211043, 0x5a1},
+    {0x211143, 0x5a1},
+    {0x200fa, 0x2},
+    {0x1200fa, 0x2},
+    {0x2200fa, 0x2},
+    {0x20019, 0x1},
+    {0x120019, 0x1},
+    {0x220019, 0x1},
+    {0x200f0, 0x600},
+    {0x200f1, 0x0},
+    {0x200f2, 0x4444},
+    {0x200f3, 0x8888},
+    {0x200f4, 0x5655},
+    {0x200f5, 0x0},
+    {0x200f6, 0x0},
+    {0x200f7, 0xf000},
+    {0x1004a, 0x500},
+    {0x1104a, 0x500},
+    {0x20025, 0x0},
+    {0x2002d, 0x0},
+    {0x12002d, 0x0},
+    {0x22002d, 0x0},
+    {0x2002c, 0x0},
+    {0x20021, 0x0},
+    {0x200c7, 0x21},
+    {0x1200c7, 0x41},
+    {0x200ca, 0x24},
+    {0x1200ca, 0x24},
+};
+
+/* PHY trained csr */
+static struct dram_cfg_param ddr_ddrphy_trained_csr[] = {
+    {0x1005f, 0x0},
+    {0x1015f, 0x0},
+    {0x1105f, 0x0},
+    {0x1115f, 0x0},
+    {0x11005f, 0x0},
+    {0x11015f, 0x0},
+    {0x11105f, 0x0},
+    {0x11115f, 0x0},
+    {0x21005f, 0x0},
+    {0x21015f, 0x0},
+    {0x21105f, 0x0},
+    {0x21115f, 0x0},
+    {0x55, 0x0},
+    {0x1055, 0x0},
+    {0x2055, 0x0},
+    {0x200c5, 0x0},
+    {0x1200c5, 0x0},
+    {0x2200c5, 0x0},
+    {0x2002e, 0x0},
+    {0x12002e, 0x0},
+    {0x22002e, 0x0},
+    {0x90204, 0x0},
+    {0x190204, 0x0},
+    {0x290204, 0x0},
+    {0x20024, 0x0},
+    {0x2003a, 0x0},
+    {0x2007d, 0x0},
+    {0x2007c, 0x0},
+    {0x120024, 0x0},
+    {0x12007d, 0x0},
+    {0x12007c, 0x0},
+    {0x220024, 0x0},
+    {0x22007d, 0x0},
+    {0x22007c, 0x0},
+    {0x20056, 0x0},
+    {0x120056, 0x0},
+    {0x220056, 0x0},
+    {0x1004d, 0x0},
+    {0x1014d, 0x0},
+    {0x1104d, 0x0},
+    {0x1114d, 0x0},
+    {0x11004d, 0x0},
+    {0x11014d, 0x0},
+    {0x11104d, 0x0},
+    {0x11114d, 0x0},
+    {0x21004d, 0x0},
+    {0x21014d, 0x0},
+    {0x21104d, 0x0},
+    {0x21114d, 0x0},
+    {0x10049, 0x0},
+    {0x10149, 0x0},
+    {0x11049, 0x0},
+    {0x11149, 0x0},
+    {0x110049, 0x0},
+    {0x110149, 0x0},
+    {0x111049, 0x0},
+    {0x111149, 0x0},
+    {0x210049, 0x0},
+    {0x210149, 0x0},
+    {0x211049, 0x0},
+    {0x211149, 0x0},
+    {0x43, 0x0},
+    {0x1043, 0x0},
+    {0x2043, 0x0},
+    {0x20018, 0x0},
+    {0x20075, 0x0},
+    {0x20050, 0x0},
+    {0x2009b, 0x0},
+    {0x20008, 0x0},
+    {0x120008, 0x0},
+    {0x220008, 0x0},
+    {0x20088, 0x0},
+    {0x200b2, 0x0},
+    {0x10043, 0x0},
+    {0x10143, 0x0},
+    {0x11043, 0x0},
+    {0x11143, 0x0},
+    {0x1200b2, 0x0},
+    {0x110043, 0x0},
+    {0x110143, 0x0},
+    {0x111043, 0x0},
+    {0x111143, 0x0},
+    {0x2200b2, 0x0},
+    {0x210043, 0x0},
+    {0x210143, 0x0},
+    {0x211043, 0x0},
+    {0x211143, 0x0},
+    {0x200fa, 0x0},
+    {0x1200fa, 0x0},
+    {0x2200fa, 0x0},
+    {0x20019, 0x0},
+    {0x120019, 0x0},
+    {0x220019, 0x0},
+    {0x200f0, 0x0},
+    {0x200f1, 0x0},
+    {0x200f2, 0x0},
+    {0x200f3, 0x0},
+    {0x200f4, 0x0},
+    {0x200f5, 0x0},
+    {0x200f6, 0x0},
+    {0x200f7, 0x0},
+    {0x1004a, 0x0},
+    {0x1104a, 0x0},
+    {0x20025, 0x0},
+    {0x2002d, 0x0},
+    {0x12002d, 0x0},
+    {0x22002d, 0x0},
+    {0x2002c, 0x0},
+    {0xd0000, 0x0},
+    {0x90000, 0x0},
+    {0x90001, 0x0},
+    {0x90002, 0x0},
+    {0x90003, 0x0},
+    {0x90004, 0x0},
+    {0x90005, 0x0},
+    {0x90029, 0x0},
+    {0x9002a, 0x0},
+    {0x9002b, 0x0},
+    {0x9002c, 0x0},
+    {0x9002d, 0x0},
+    {0x9002e, 0x0},
+    {0x9002f, 0x0},
+    {0x90030, 0x0},
+    {0x90031, 0x0},
+    {0x90032, 0x0},
+    {0x90033, 0x0},
+    {0x90034, 0x0},
+    {0x90035, 0x0},
+    {0x90036, 0x0},
+    {0x90037, 0x0},
+    {0x90038, 0x0},
+    {0x90039, 0x0},
+    {0x9003a, 0x0},
+    {0x9003b, 0x0},
+    {0x9003c, 0x0},
+    {0x9003d, 0x0},
+    {0x9003e, 0x0},
+    {0x9003f, 0x0},
+    {0x90040, 0x0},
+    {0x90041, 0x0},
+    {0x90042, 0x0},
+    {0x90043, 0x0},
+    {0x90044, 0x0},
+    {0x90045, 0x0},
+    {0x90046, 0x0},
+    {0x90047, 0x0},
+    {0x90048, 0x0},
+    {0x90049, 0x0},
+    {0x9004a, 0x0},
+    {0x9004b, 0x0},
+    {0x9004c, 0x0},
+    {0x9004d, 0x0},
+    {0x9004e, 0x0},
+    {0x9004f, 0x0},
+    {0x90050, 0x0},
+    {0x90051, 0x0},
+    {0x90052, 0x0},
+    {0x90053, 0x0},
+    {0x90054, 0x0},
+    {0x90055, 0x0},
+    {0x90056, 0x0},
+    {0x90057, 0x0},
+    {0x90058, 0x0},
+    {0x90059, 0x0},
+    {0x9005a, 0x0},
+    {0x9005b, 0x0},
+    {0x9005c, 0x0},
+    {0x9005d, 0x0},
+    {0x9005e, 0x0},
+    {0x9005f, 0x0},
+    {0x90060, 0x0},
+    {0x90061, 0x0},
+    {0x90062, 0x0},
+    {0x90063, 0x0},
+    {0x90064, 0x0},
+    {0x90065, 0x0},
+    {0x90066, 0x0},
+    {0x90067, 0x0},
+    {0x90068, 0x0},
+    {0x90069, 0x0},
+    {0x9006a, 0x0},
+    {0x9006b, 0x0},
+    {0x9006c, 0x0},
+    {0x9006d, 0x0},
+    {0x9006e, 0x0},
+    {0x9006f, 0x0},
+    {0x90070, 0x0},
+    {0x90071, 0x0},
+    {0x90072, 0x0},
+    {0x90073, 0x0},
+    {0x90074, 0x0},
+    {0x90075, 0x0},
+    {0x90076, 0x0},
+    {0x90077, 0x0},
+    {0x90078, 0x0},
+    {0x90079, 0x0},
+    {0x9007a, 0x0},
+    {0x9007b, 0x0},
+    {0x9007c, 0x0},
+    {0x9007d, 0x0},
+    {0x9007e, 0x0},
+    {0x9007f, 0x0},
+    {0x90080, 0x0},
+    {0x90081, 0x0},
+    {0x90082, 0x0},
+    {0x90083, 0x0},
+    {0x90084, 0x0},
+    {0x90085, 0x0},
+    {0x90086, 0x0},
+    {0x90087, 0x0},
+    {0x90088, 0x0},
+    {0x90089, 0x0},
+    {0x9008a, 0x0},
+    {0x9008b, 0x0},
+    {0x9008c, 0x0},
+    {0x9008d, 0x0},
+    {0x9008e, 0x0},
+    {0x9008f, 0x0},
+    {0x90090, 0x0},
+    {0x90091, 0x0},
+    {0x90092, 0x0},
+    {0x90093, 0x0},
+    {0x90094, 0x0},
+    {0x90095, 0x0},
+    {0x90096, 0x0},
+    {0x90097, 0x0},
+    {0x90098, 0x0},
+    {0x90099, 0x0},
+    {0x9009a, 0x0},
+    {0x9009b, 0x0},
+    {0x9009c, 0x0},
+    {0x9009d, 0x0},
+    {0x9009e, 0x0},
+    {0x9009f, 0x0},
+    {0x900a0, 0x0},
+    {0x900a1, 0x0},
+    {0x900a2, 0x0},
+    {0x900a3, 0x0},
+    {0x900a4, 0x0},
+    {0x900a5, 0x0},
+    {0x900a6, 0x0},
+    {0x900a7, 0x0},
+    {0x900a8, 0x0},
+    {0x900a9, 0x0},
+    {0x40000, 0x0},
+    {0x40020, 0x0},
+    {0x40040, 0x0},
+    {0x40060, 0x0},
+    {0x40001, 0x0},
+    {0x40021, 0x0},
+    {0x40041, 0x0},
+    {0x40061, 0x0},
+    {0x40002, 0x0},
+    {0x40022, 0x0},
+    {0x40042, 0x0},
+    {0x40062, 0x0},
+    {0x40003, 0x0},
+    {0x40023, 0x0},
+    {0x40043, 0x0},
+    {0x40063, 0x0},
+    {0x40004, 0x0},
+    {0x40024, 0x0},
+    {0x40044, 0x0},
+    {0x40064, 0x0},
+    {0x40005, 0x0},
+    {0x40025, 0x0},
+    {0x40045, 0x0},
+    {0x40065, 0x0},
+    {0x40006, 0x0},
+    {0x40026, 0x0},
+    {0x40046, 0x0},
+    {0x40066, 0x0},
+    {0x40007, 0x0},
+    {0x40027, 0x0},
+    {0x40047, 0x0},
+    {0x40067, 0x0},
+    {0x40008, 0x0},
+    {0x40028, 0x0},
+    {0x40048, 0x0},
+    {0x40068, 0x0},
+    {0x40009, 0x0},
+    {0x40029, 0x0},
+    {0x40049, 0x0},
+    {0x40069, 0x0},
+    {0x4000a, 0x0},
+    {0x4002a, 0x0},
+    {0x4004a, 0x0},
+    {0x4006a, 0x0},
+    {0x4000b, 0x0},
+    {0x4002b, 0x0},
+    {0x4004b, 0x0},
+    {0x4006b, 0x0},
+    {0x4000c, 0x0},
+    {0x4002c, 0x0},
+    {0x4004c, 0x0},
+    {0x4006c, 0x0},
+    {0x4000d, 0x0},
+    {0x4002d, 0x0},
+    {0x4004d, 0x0},
+    {0x4006d, 0x0},
+    {0x4000e, 0x0},
+    {0x4002e, 0x0},
+    {0x4004e, 0x0},
+    {0x4006e, 0x0},
+    {0x4000f, 0x0},
+    {0x4002f, 0x0},
+    {0x4004f, 0x0},
+    {0x4006f, 0x0},
+    {0x40010, 0x0},
+    {0x40030, 0x0},
+    {0x40050, 0x0},
+    {0x40070, 0x0},
+    {0x40011, 0x0},
+    {0x40031, 0x0},
+    {0x40051, 0x0},
+    {0x40071, 0x0},
+    {0x40012, 0x0},
+    {0x40032, 0x0},
+    {0x40052, 0x0},
+    {0x40072, 0x0},
+    {0x40013, 0x0},
+    {0x40033, 0x0},
+    {0x40053, 0x0},
+    {0x40073, 0x0},
+    {0x40014, 0x0},
+    {0x40034, 0x0},
+    {0x40054, 0x0},
+    {0x40074, 0x0},
+    {0x40015, 0x0},
+    {0x40035, 0x0},
+    {0x40055, 0x0},
+    {0x40075, 0x0},
+    {0x40016, 0x0},
+    {0x40036, 0x0},
+    {0x40056, 0x0},
+    {0x40076, 0x0},
+    {0x40017, 0x0},
+    {0x40037, 0x0},
+    {0x40057, 0x0},
+    {0x40077, 0x0},
+    {0x40018, 0x0},
+    {0x40038, 0x0},
+    {0x40058, 0x0},
+    {0x40078, 0x0},
+    {0x40019, 0x0},
+    {0x40039, 0x0},
+    {0x40059, 0x0},
+    {0x40079, 0x0},
+    {0x4001a, 0x0},
+    {0x4003a, 0x0},
+    {0x4005a, 0x0},
+    {0x4007a, 0x0},
+    {0x900aa, 0x0},
+    {0x900ab, 0x0},
+    {0x900ac, 0x0},
+    {0x900ad, 0x0},
+    {0x900ae, 0x0},
+    {0x900af, 0x0},
+    {0x900b0, 0x0},
+    {0x900b1, 0x0},
+    {0x900b2, 0x0},
+    {0x900b3, 0x0},
+    {0x900b4, 0x0},
+    {0x900b5, 0x0},
+    {0x900b6, 0x0},
+    {0x900b7, 0x0},
+    {0x900b8, 0x0},
+    {0x900b9, 0x0},
+    {0x900ba, 0x0},
+    {0x900bb, 0x0},
+    {0x900bc, 0x0},
+    {0x900bd, 0x0},
+    {0x900be, 0x0},
+    {0x900bf, 0x0},
+    {0x900c0, 0x0},
+    {0x900c1, 0x0},
+    {0x900c2, 0x0},
+    {0x900c3, 0x0},
+    {0x900c4, 0x0},
+    {0x900c5, 0x0},
+    {0x900c6, 0x0},
+    {0x900c7, 0x0},
+    {0x900c8, 0x0},
+    {0x900c9, 0x0},
+    {0x900ca, 0x0},
+    {0x900cb, 0x0},
+    {0x900cc, 0x0},
+    {0x900cd, 0x0},
+    {0x900ce, 0x0},
+    {0x900cf, 0x0},
+    {0x900d0, 0x0},
+    {0x900d1, 0x0},
+    {0x900d2, 0x0},
+    {0x900d3, 0x0},
+    {0x900d4, 0x0},
+    {0x900d5, 0x0},
+    {0x900d6, 0x0},
+    {0x900d7, 0x0},
+    {0x900d8, 0x0},
+    {0x900d9, 0x0},
+    {0x900da, 0x0},
+    {0x900db, 0x0},
+    {0x900dc, 0x0},
+    {0x900dd, 0x0},
+    {0x900de, 0x0},
+    {0x900df, 0x0},
+    {0x900e0, 0x0},
+    {0x900e1, 0x0},
+    {0x900e2, 0x0},
+    {0x900e3, 0x0},
+    {0x900e4, 0x0},
+    {0x900e5, 0x0},
+    {0x900e6, 0x0},
+    {0x900e7, 0x0},
+    {0x900e8, 0x0},
+    {0x900e9, 0x0},
+    {0x900ea, 0x0},
+    {0x900eb, 0x0},
+    {0x900ec, 0x0},
+    {0x900ed, 0x0},
+    {0x900ee, 0x0},
+    {0x900ef, 0x0},
+    {0x900f0, 0x0},
+    {0x900f1, 0x0},
+    {0x900f2, 0x0},
+    {0x900f3, 0x0},
+    {0x900f4, 0x0},
+    {0x900f5, 0x0},
+    {0x900f6, 0x0},
+    {0x900f7, 0x0},
+    {0x900f8, 0x0},
+    {0x900f9, 0x0},
+    {0x900fa, 0x0},
+    {0x900fb, 0x0},
+    {0x900fc, 0x0},
+    {0x900fd, 0x0},
+    {0x900fe, 0x0},
+    {0x900ff, 0x0},
+    {0x90100, 0x0},
+    {0x90101, 0x0},
+    {0x90102, 0x0},
+    {0x90103, 0x0},
+    {0x90104, 0x0},
+    {0x90105, 0x0},
+    {0x90106, 0x0},
+    {0x90107, 0x0},
+    {0x90108, 0x0},
+    {0x90109, 0x0},
+    {0x9010a, 0x0},
+    {0x9010b, 0x0},
+    {0x9010c, 0x0},
+    {0x9010d, 0x0},
+    {0x9010e, 0x0},
+    {0x9010f, 0x0},
+    {0x90110, 0x0},
+    {0x90111, 0x0},
+    {0x90112, 0x0},
+    {0x90113, 0x0},
+    {0x90114, 0x0},
+    {0x90115, 0x0},
+    {0x90116, 0x0},
+    {0x90117, 0x0},
+    {0x90118, 0x0},
+    {0x90119, 0x0},
+    {0x9011a, 0x0},
+    {0x9011b, 0x0},
+    {0x9011c, 0x0},
+    {0x9011d, 0x0},
+    {0x9011e, 0x0},
+    {0x9011f, 0x0},
+    {0x90120, 0x0},
+    {0x90121, 0x0},
+    {0x90122, 0x0},
+    {0x90123, 0x0},
+    {0x90124, 0x0},
+    {0x90125, 0x0},
+    {0x90126, 0x0},
+    {0x90127, 0x0},
+    {0x90128, 0x0},
+    {0x90129, 0x0},
+    {0x9012a, 0x0},
+    {0x9012b, 0x0},
+    {0x9012c, 0x0},
+    {0x9012d, 0x0},
+    {0x9012e, 0x0},
+    {0x9012f, 0x0},
+    {0x90130, 0x0},
+    {0x90131, 0x0},
+    {0x90132, 0x0},
+    {0x90133, 0x0},
+    {0x90134, 0x0},
+    {0x90135, 0x0},
+    {0x90136, 0x0},
+    {0x90137, 0x0},
+    {0x90138, 0x0},
+    {0x90139, 0x0},
+    {0x9013a, 0x0},
+    {0x9013b, 0x0},
+    {0x9013c, 0x0},
+    {0x9013d, 0x0},
+    {0x9013e, 0x0},
+    {0x9013f, 0x0},
+    {0x90140, 0x0},
+    {0x90141, 0x0},
+    {0x90142, 0x0},
+    {0x90143, 0x0},
+    {0x90144, 0x0},
+    {0x90145, 0x0},
+    {0x90146, 0x0},
+    {0x90147, 0x0},
+    {0x90148, 0x0},
+    {0x90149, 0x0},
+    {0x9014a, 0x0},
+    {0x9014b, 0x0},
+    {0x9014c, 0x0},
+    {0x9014d, 0x0},
+    {0x9014e, 0x0},
+    {0x9014f, 0x0},
+    {0x90150, 0x0},
+    {0x90151, 0x0},
+    {0x90152, 0x0},
+    {0x90153, 0x0},
+    {0x90154, 0x0},
+    {0x90155, 0x0},
+    {0x90156, 0x0},
+    {0x90157, 0x0},
+    {0x90158, 0x0},
+    {0x90159, 0x0},
+    {0x9015a, 0x0},
+    {0x9015b, 0x0},
+    {0x9015c, 0x0},
+    {0x9015d, 0x0},
+    {0x9015e, 0x0},
+    {0x9015f, 0x0},
+    {0x90160, 0x0},
+    {0x90161, 0x0},
+    {0x90162, 0x0},
+    {0x90163, 0x0},
+    {0x90164, 0x0},
+    {0x90165, 0x0},
+    {0x90166, 0x0},
+    {0x90167, 0x0},
+    {0x90168, 0x0},
+    {0x90169, 0x0},
+    {0x9016a, 0x0},
+    {0x9016b, 0x0},
+    {0x9016c, 0x0},
+    {0x9016d, 0x0},
+    {0x9016e, 0x0},
+    {0x9016f, 0x0},
+    {0x90170, 0x0},
+    {0x90171, 0x0},
+    {0x90172, 0x0},
+    {0x90173, 0x0},
+    {0x90174, 0x0},
+    {0x90175, 0x0},
+    {0x90176, 0x0},
+    {0x90177, 0x0},
+    {0x90178, 0x0},
+    {0x90179, 0x0},
+    {0x9017a, 0x0},
+    {0x9017b, 0x0},
+    {0x9017c, 0x0},
+    {0x9017d, 0x0},
+    {0x9017e, 0x0},
+    {0x9017f, 0x0},
+    {0x90180, 0x0},
+    {0x90181, 0x0},
+    {0x90182, 0x0},
+    {0x90183, 0x0},
+    {0x90184, 0x0},
+    {0x90006, 0x0},
+    {0x90007, 0x0},
+    {0x90008, 0x0},
+    {0x90009, 0x0},
+    {0x9000a, 0x0},
+    {0x9000b, 0x0},
+    {0xd00e7, 0x0},
+    {0x90017, 0x0},
+    {0x9001f, 0x0},
+    {0x90026, 0x0},
+    {0x400d0, 0x0},
+    {0x400d1, 0x0},
+    {0x400d2, 0x0},
+    {0x400d3, 0x0},
+    {0x400d4, 0x0},
+    {0x400d5, 0x0},
+    {0x400d6, 0x0},
+    {0x400d7, 0x0},
+    {0x200be, 0x0},
+    {0x2000b, 0x0},
+    {0x2000c, 0x0},
+    {0x2000d, 0x0},
+    {0x2000e, 0x0},
+    {0x12000b, 0x0},
+    {0x12000c, 0x0},
+    {0x12000d, 0x0},
+    {0x12000e, 0x0},
+    {0x22000b, 0x0},
+    {0x22000c, 0x0},
+    {0x22000d, 0x0},
+    {0x22000e, 0x0},
+    {0x9000c, 0x0},
+    {0x9000d, 0x0},
+    {0x9000e, 0x0},
+    {0x9000f, 0x0},
+    {0x90010, 0x0},
+    {0x90011, 0x0},
+    {0x90012, 0x0},
+    {0x90013, 0x0},
+    {0x20010, 0x0},
+    {0x20011, 0x0},
+    {0x120010, 0x0},
+    {0x120011, 0x0},
+    {0x40080, 0x0},
+    {0x40081, 0x0},
+    {0x40082, 0x0},
+    {0x40083, 0x0},
+    {0x40084, 0x0},
+    {0x40085, 0x0},
+    {0x140080, 0x0},
+    {0x140081, 0x0},
+    {0x140082, 0x0},
+    {0x140083, 0x0},
+    {0x140084, 0x0},
+    {0x140085, 0x0},
+    {0x240080, 0x0},
+    {0x240081, 0x0},
+    {0x240082, 0x0},
+    {0x240083, 0x0},
+    {0x240084, 0x0},
+    {0x240085, 0x0},
+    {0x400fd, 0x0},
+    {0x400f1, 0x0},
+    {0x10011, 0x0},
+    {0x10012, 0x0},
+    {0x10013, 0x0},
+    {0x10018, 0x0},
+    {0x10002, 0x0},
+    {0x100b2, 0x0},
+    {0x101b4, 0x0},
+    {0x102b4, 0x0},
+    {0x103b4, 0x0},
+    {0x104b4, 0x0},
+    {0x105b4, 0x0},
+    {0x106b4, 0x0},
+    {0x107b4, 0x0},
+    {0x108b4, 0x0},
+    {0x11011, 0x0},
+    {0x11012, 0x0},
+    {0x11013, 0x0},
+    {0x11018, 0x0},
+    {0x11002, 0x0},
+    {0x110b2, 0x0},
+    {0x111b4, 0x0},
+    {0x112b4, 0x0},
+    {0x113b4, 0x0},
+    {0x114b4, 0x0},
+    {0x115b4, 0x0},
+    {0x116b4, 0x0},
+    {0x117b4, 0x0},
+    {0x118b4, 0x0},
+    {0x20089, 0x0},
+    {0xc0080, 0x0},
+    {0x200cb, 0x0},
+    {0x10068, 0x0},
+    {0x10069, 0x0},
+    {0x10168, 0x0},
+    {0x10169, 0x0},
+    {0x10268, 0x0},
+    {0x10269, 0x0},
+    {0x10368, 0x0},
+    {0x10369, 0x0},
+    {0x10468, 0x0},
+    {0x10469, 0x0},
+    {0x10568, 0x0},
+    {0x10569, 0x0},
+    {0x10668, 0x0},
+    {0x10669, 0x0},
+    {0x10768, 0x0},
+    {0x10769, 0x0},
+    {0x10868, 0x0},
+    {0x10869, 0x0},
+    {0x100aa, 0x0},
+    {0x10062, 0x0},
+    {0x10001, 0x0},
+    {0x100a0, 0x0},
+    {0x100a1, 0x0},
+    {0x100a2, 0x0},
+    {0x100a3, 0x0},
+    {0x100a4, 0x0},
+    {0x100a5, 0x0},
+    {0x100a6, 0x0},
+    {0x100a7, 0x0},
+    {0x11068, 0x0},
+    {0x11069, 0x0},
+    {0x11168, 0x0},
+    {0x11169, 0x0},
+    {0x11268, 0x0},
+    {0x11269, 0x0},
+    {0x11368, 0x0},
+    {0x11369, 0x0},
+    {0x11468, 0x0},
+    {0x11469, 0x0},
+    {0x11568, 0x0},
+    {0x11569, 0x0},
+    {0x11668, 0x0},
+    {0x11669, 0x0},
+    {0x11768, 0x0},
+    {0x11769, 0x0},
+    {0x11868, 0x0},
+    {0x11869, 0x0},
+    {0x110aa, 0x0},
+    {0x11062, 0x0},
+    {0x11001, 0x0},
+    {0x110a0, 0x0},
+    {0x110a1, 0x0},
+    {0x110a2, 0x0},
+    {0x110a3, 0x0},
+    {0x110a4, 0x0},
+    {0x110a5, 0x0},
+    {0x110a6, 0x0},
+    {0x110a7, 0x0},
+    {0x80, 0x0},
+    {0x1080, 0x0},
+    {0x2080, 0x0},
+    {0x10020, 0x0},
+    {0x10080, 0x0},
+    {0x10081, 0x0},
+    {0x100d0, 0x0},
+    {0x100d1, 0x0},
+    {0x1008c, 0x0},
+    {0x1008d, 0x0},
+    {0x10180, 0x0},
+    {0x10181, 0x0},
+    {0x101d0, 0x0},
+    {0x101d1, 0x0},
+    {0x1018c, 0x0},
+    {0x1018d, 0x0},
+    {0x100c0, 0x0},
+    {0x100c1, 0x0},
+    {0x101c0, 0x0},
+    {0x101c1, 0x0},
+    {0x102c0, 0x0},
+    {0x102c1, 0x0},
+    {0x103c0, 0x0},
+    {0x103c1, 0x0},
+    {0x104c0, 0x0},
+    {0x104c1, 0x0},
+    {0x105c0, 0x0},
+    {0x105c1, 0x0},
+    {0x106c0, 0x0},
+    {0x106c1, 0x0},
+    {0x107c0, 0x0},
+    {0x107c1, 0x0},
+    {0x108c0, 0x0},
+    {0x108c1, 0x0},
+    {0x100ae, 0x0},
+    {0x100af, 0x0},
+    {0x11020, 0x0},
+    {0x11080, 0x0},
+    {0x11081, 0x0},
+    {0x110d0, 0x0},
+    {0x110d1, 0x0},
+    {0x1108c, 0x0},
+    {0x1108d, 0x0},
+    {0x11180, 0x0},
+    {0x11181, 0x0},
+    {0x111d0, 0x0},
+    {0x111d1, 0x0},
+    {0x1118c, 0x0},
+    {0x1118d, 0x0},
+    {0x110c0, 0x0},
+    {0x110c1, 0x0},
+    {0x111c0, 0x0},
+    {0x111c1, 0x0},
+    {0x112c0, 0x0},
+    {0x112c1, 0x0},
+    {0x113c0, 0x0},
+    {0x113c1, 0x0},
+    {0x114c0, 0x0},
+    {0x114c1, 0x0},
+    {0x115c0, 0x0},
+    {0x115c1, 0x0},
+    {0x116c0, 0x0},
+    {0x116c1, 0x0},
+    {0x117c0, 0x0},
+    {0x117c1, 0x0},
+    {0x118c0, 0x0},
+    {0x118c1, 0x0},
+    {0x110ae, 0x0},
+    {0x110af, 0x0},
+    {0x90201, 0x0},
+    {0x90202, 0x0},
+    {0x90203, 0x0},
+    {0x90205, 0x0},
+    {0x90206, 0x0},
+    {0x90207, 0x0},
+    {0x90208, 0x0},
+    {0x20020, 0x0},
+    {0x100080, 0x0},
+    {0x101080, 0x0},
+    {0x102080, 0x0},
+    {0x110020, 0x0},
+    {0x110080, 0x0},
+    {0x110081, 0x0},
+    {0x1100d0, 0x0},
+    {0x1100d1, 0x0},
+    {0x11008c, 0x0},
+    {0x11008d, 0x0},
+    {0x110180, 0x0},
+    {0x110181, 0x0},
+    {0x1101d0, 0x0},
+    {0x1101d1, 0x0},
+    {0x11018c, 0x0},
+    {0x11018d, 0x0},
+    {0x1100c0, 0x0},
+    {0x1100c1, 0x0},
+    {0x1101c0, 0x0},
+    {0x1101c1, 0x0},
+    {0x1102c0, 0x0},
+    {0x1102c1, 0x0},
+    {0x1103c0, 0x0},
+    {0x1103c1, 0x0},
+    {0x1104c0, 0x0},
+    {0x1104c1, 0x0},
+    {0x1105c0, 0x0},
+    {0x1105c1, 0x0},
+    {0x1106c0, 0x0},
+    {0x1106c1, 0x0},
+    {0x1107c0, 0x0},
+    {0x1107c1, 0x0},
+    {0x1108c0, 0x0},
+    {0x1108c1, 0x0},
+    {0x1100ae, 0x0},
+    {0x1100af, 0x0},
+    {0x111020, 0x0},
+    {0x111080, 0x0},
+    {0x111081, 0x0},
+    {0x1110d0, 0x0},
+    {0x1110d1, 0x0},
+    {0x11108c, 0x0},
+    {0x11108d, 0x0},
+    {0x111180, 0x0},
+    {0x111181, 0x0},
+    {0x1111d0, 0x0},
+    {0x1111d1, 0x0},
+    {0x11118c, 0x0},
+    {0x11118d, 0x0},
+    {0x1110c0, 0x0},
+    {0x1110c1, 0x0},
+    {0x1111c0, 0x0},
+    {0x1111c1, 0x0},
+    {0x1112c0, 0x0},
+    {0x1112c1, 0x0},
+    {0x1113c0, 0x0},
+    {0x1113c1, 0x0},
+    {0x1114c0, 0x0},
+    {0x1114c1, 0x0},
+    {0x1115c0, 0x0},
+    {0x1115c1, 0x0},
+    {0x1116c0, 0x0},
+    {0x1116c1, 0x0},
+    {0x1117c0, 0x0},
+    {0x1117c1, 0x0},
+    {0x1118c0, 0x0},
+    {0x1118c1, 0x0},
+    {0x1110ae, 0x0},
+    {0x1110af, 0x0},
+    {0x190201, 0x0},
+    {0x190202, 0x0},
+    {0x190203, 0x0},
+    {0x190205, 0x0},
+    {0x190206, 0x0},
+    {0x190207, 0x0},
+    {0x190208, 0x0},
+    {0x120020, 0x0},
+    {0x200080, 0x0},
+    {0x201080, 0x0},
+    {0x202080, 0x0},
+    {0x210020, 0x0},
+    {0x210080, 0x0},
+    {0x210081, 0x0},
+    {0x2100d0, 0x0},
+    {0x2100d1, 0x0},
+    {0x21008c, 0x0},
+    {0x21008d, 0x0},
+    {0x210180, 0x0},
+    {0x210181, 0x0},
+    {0x2101d0, 0x0},
+    {0x2101d1, 0x0},
+    {0x21018c, 0x0},
+    {0x21018d, 0x0},
+    {0x2100c0, 0x0},
+    {0x2100c1, 0x0},
+    {0x2101c0, 0x0},
+    {0x2101c1, 0x0},
+    {0x2102c0, 0x0},
+    {0x2102c1, 0x0},
+    {0x2103c0, 0x0},
+    {0x2103c1, 0x0},
+    {0x2104c0, 0x0},
+    {0x2104c1, 0x0},
+    {0x2105c0, 0x0},
+    {0x2105c1, 0x0},
+    {0x2106c0, 0x0},
+    {0x2106c1, 0x0},
+    {0x2107c0, 0x0},
+    {0x2107c1, 0x0},
+    {0x2108c0, 0x0},
+    {0x2108c1, 0x0},
+    {0x2100ae, 0x0},
+    {0x2100af, 0x0},
+    {0x211020, 0x0},
+    {0x211080, 0x0},
+    {0x211081, 0x0},
+    {0x2110d0, 0x0},
+    {0x2110d1, 0x0},
+    {0x21108c, 0x0},
+    {0x21108d, 0x0},
+    {0x211180, 0x0},
+    {0x211181, 0x0},
+    {0x2111d0, 0x0},
+    {0x2111d1, 0x0},
+    {0x21118c, 0x0},
+    {0x21118d, 0x0},
+    {0x2110c0, 0x0},
+    {0x2110c1, 0x0},
+    {0x2111c0, 0x0},
+    {0x2111c1, 0x0},
+    {0x2112c0, 0x0},
+    {0x2112c1, 0x0},
+    {0x2113c0, 0x0},
+    {0x2113c1, 0x0},
+    {0x2114c0, 0x0},
+    {0x2114c1, 0x0},
+    {0x2115c0, 0x0},
+    {0x2115c1, 0x0},
+    {0x2116c0, 0x0},
+    {0x2116c1, 0x0},
+    {0x2117c0, 0x0},
+    {0x2117c1, 0x0},
+    {0x2118c0, 0x0},
+    {0x2118c1, 0x0},
+    {0x2110ae, 0x0},
+    {0x2110af, 0x0},
+    {0x290201, 0x0},
+    {0x290202, 0x0},
+    {0x290203, 0x0},
+    {0x290205, 0x0},
+    {0x290206, 0x0},
+    {0x290207, 0x0},
+    {0x290208, 0x0},
+    {0x220020, 0x0},
+    {0x20077, 0x0},
+    {0x20072, 0x0},
+    {0x20073, 0x0},
+    {0x400c0, 0x0},
+    {0x10040, 0x0},
+    {0x10140, 0x0},
+    {0x10240, 0x0},
+    {0x10340, 0x0},
+    {0x10440, 0x0},
+    {0x10540, 0x0},
+    {0x10640, 0x0},
+    {0x10740, 0x0},
+    {0x10840, 0x0},
+    {0x11040, 0x0},
+    {0x11140, 0x0},
+    {0x11240, 0x0},
+    {0x11340, 0x0},
+    {0x11440, 0x0},
+    {0x11540, 0x0},
+    {0x11640, 0x0},
+    {0x11740, 0x0},
+    {0x11840, 0x0},
+};
+
+/* P0 message block parameter for training firmware */
+static struct dram_cfg_param ddr_fsp0_cfg[] = {
+    {0xd0000, 0x0},
+    {0x54003, 0x960},
+    {0x54004, 0x4},
+    {0x54006, 0x15},
+    {0x54008, 0x131f},
+    {0x54009, 0xc8},
+    {0x5400b, 0x4},
+    {0x5400d, 0x100},
+    {0x5400f, 0x100},
+    {0x54012, 0x110},
+    {0x54019, 0x24c4},
+    {0x5401a, 0x33},
+    {0x5401b, 0x4846},
+    {0x5401c, 0x4808},
+    {0x5401e, 0x4},
+    {0x5401f, 0x24c4},
+    {0x54020, 0x33},
+    {0x54021, 0x4846},
+    {0x54022, 0x4808},
+    {0x54024, 0x4},
+    {0x54032, 0xc400},
+    {0x54033, 0x3324},
+    {0x54034, 0x4600},
+    {0x54035, 0x848},
+    {0x54036, 0x48},
+    {0x54037, 0x400},
+    {0x54038, 0xc400},
+    {0x54039, 0x3324},
+    {0x5403a, 0x4600},
+    {0x5403b, 0x848},
+    {0x5403c, 0x48},
+    {0x5403d, 0x400},
+    {0xd0000, 0x1}
+};
+
+/* P1 message block parameter for training firmware */
+static struct dram_cfg_param ddr_fsp1_cfg[] = {
+    {0xd0000, 0x0},
+    {0x54002, 0x1},
+    {0x54003, 0x4b0},
+    {0x54004, 0x4},
+    {0x54006, 0x15},
+    {0x54008, 0x121f},
+    {0x54009, 0xc8},
+    {0x5400b, 0x4},
+    {0x5400d, 0x100},
+    {0x5400f, 0x100},
+    {0x54012, 0x110},
+    {0x54019, 0x52a4},
+    {0x5401a, 0x33},
+    {0x5401b, 0x4846},
+    {0x5401c, 0x4808},
+    {0x5401e, 0x4},
+    {0x5401f, 0x52a4},
+    {0x54020, 0x33},
+    {0x54021, 0x4846},
+    {0x54022, 0x4808},
+    {0x54024, 0x4},
+    {0x54032, 0xa400},
+    {0x54033, 0x3352},
+    {0x54034, 0x4600},
+    {0x54035, 0x848},
+    {0x54036, 0x48},
+    {0x54037, 0x400},
+    {0x54038, 0xa400},
+    {0x54039, 0x3352},
+    {0x5403a, 0x4600},
+    {0x5403b, 0x848},
+    {0x5403c, 0x48},
+    {0x5403d, 0x400},
+    {0xd0000, 0x1}
+};
+
+/* P2 message block parameter for training firmware */
+static struct dram_cfg_param ddr_fsp2_cfg[] = {
+    {0xd0000, 0x0},
+    {0x54002, 0x102},
+    {0x54003, 0x270},
+    {0x54004, 0x4},
+    {0x54006, 0x15},
+    {0x54008, 0x121f},
+    {0x54009, 0xc8},
+    {0x5400b, 0x4},
+    {0x5400d, 0x100},
+    {0x5400f, 0x100},
+    {0x54012, 0x110},
+    {0x54019, 0x994},
+    {0x5401a, 0x33},
+    {0x5401b, 0x4846},
+    {0x5401c, 0x4800},
+    {0x5401e, 0x4},
+    {0x5401f, 0x994},
+    {0x54020, 0x33},
+    {0x54021, 0x4846},
+    {0x54022, 0x4800},
+    {0x54024, 0x4},
+    {0x54032, 0x9400},
+    {0x54033, 0x3309},
+    {0x54034, 0x4600},
+    {0x54035, 0x48},
+    {0x54036, 0x48},
+    {0x54037, 0x400},
+    {0x54038, 0x9400},
+    {0x54039, 0x3309},
+    {0x5403a, 0x4600},
+    {0x5403b, 0x48},
+    {0x5403c, 0x48},
+    {0x5403d, 0x400},
+    {0xd0000, 0x1}
+};
+
+
+/* P0 2D message block parameter for training firmware */
+static struct dram_cfg_param ddr_fsp0_2d_cfg[] = {
+    {0xd0000, 0x0},
+    {0x54003, 0x960},
+    {0x54004, 0x4},
+    {0x54006, 0x15},
+    {0x54008, 0x61},
+    {0x54009, 0xc8},
+    {0x5400b, 0x4},
+    {0x5400d, 0x100},
+    {0x5400f, 0x100},
+    {0x54010, 0x2080},
+    {0x54012, 0x110},
+    {0x54019, 0x24c4},
+    {0x5401a, 0x33},
+    {0x5401b, 0x4846},
+    {0x5401c, 0x4808},
+    {0x5401e, 0x4},
+    {0x5401f, 0x24c4},
+    {0x54020, 0x33},
+    {0x54021, 0x4846},
+    {0x54022, 0x4808},
+    {0x54024, 0x4},
+    {0x54032, 0xc400},
+    {0x54033, 0x3324},
+    {0x54034, 0x4600},
+    {0x54035, 0x848},
+    {0x54036, 0x48},
+    {0x54037, 0x400},
+    {0x54038, 0xc400},
+    {0x54039, 0x3324},
+    {0x5403a, 0x4600},
+    {0x5403b, 0x848},
+    {0x5403c, 0x48},
+    {0x5403d, 0x400},
+    {0xd0000, 0x1}
+};
+
+/* DRAM PHY init engine image */
+static struct dram_cfg_param ddr_phy_pie[] = {
+    {0xd0000, 0x0},
+    {0x90000, 0x10},
+    {0x90001, 0x400},
+    {0x90002, 0x10e},
+    {0x90003, 0x0},
+    {0x90004, 0x0},
+    {0x90005, 0x8},
+    {0x90029, 0xb},
+    {0x9002a, 0x480},
+    {0x9002b, 0x109},
+    {0x9002c, 0x8},
+    {0x9002d, 0x448},
+    {0x9002e, 0x139},
+    {0x9002f, 0x8},
+    {0x90030, 0x478},
+    {0x90031, 0x109},
+    {0x90032, 0x0},
+    {0x90033, 0xe8},
+    {0x90034, 0x109},
+    {0x90035, 0x2},
+    {0x90036, 0x10},
+    {0x90037, 0x139},
+    {0x90038, 0xb},
+    {0x90039, 0x7c0},
+    {0x9003a, 0x139},
+    {0x9003b, 0x44},
+    {0x9003c, 0x633},
+    {0x9003d, 0x159},
+    {0x9003e, 0x14f},
+    {0x9003f, 0x630},
+    {0x90040, 0x159},
+    {0x90041, 0x47},
+    {0x90042, 0x633},
+    {0x90043, 0x149},
+    {0x90044, 0x4f},
+    {0x90045, 0x633},
+    {0x90046, 0x179},
+    {0x90047, 0x8},
+    {0x90048, 0xe0},
+    {0x90049, 0x109},
+    {0x9004a, 0x0},
+    {0x9004b, 0x7c8},
+    {0x9004c, 0x109},
+    {0x9004d, 0x0},
+    {0x9004e, 0x1},
+    {0x9004f, 0x8},
+    {0x90050, 0x30},
+    {0x90051, 0x65a},
+    {0x90052, 0x9},
+    {0x90053, 0x0},
+    {0x90054, 0x45a},
+    {0x90055, 0x9},
+    {0x90056, 0x0},
+    {0x90057, 0x448},
+    {0x90058, 0x109},
+    {0x90059, 0x40},
+    {0x9005a, 0x633},
+    {0x9005b, 0x179},
+    {0x9005c, 0x1},
+    {0x9005d, 0x618},
+    {0x9005e, 0x109},
+    {0x9005f, 0x40c0},
+    {0x90060, 0x633},
+    {0x90061, 0x149},
+    {0x90062, 0x8},
+    {0x90063, 0x4},
+    {0x90064, 0x48},
+    {0x90065, 0x4040},
+    {0x90066, 0x633},
+    {0x90067, 0x149},
+    {0x90068, 0x0},
+    {0x90069, 0x4},
+    {0x9006a, 0x48},
+    {0x9006b, 0x40},
+    {0x9006c, 0x633},
+    {0x9006d, 0x149},
+    {0x9006e, 0x0},
+    {0x9006f, 0x658},
+    {0x90070, 0x109},
+    {0x90071, 0x10},
+    {0x90072, 0x4},
+    {0x90073, 0x18},
+    {0x90074, 0x0},
+    {0x90075, 0x4},
+    {0x90076, 0x78},
+    {0x90077, 0x549},
+    {0x90078, 0x633},
+    {0x90079, 0x159},
+    {0x9007a, 0xd49},
+    {0x9007b, 0x633},
+    {0x9007c, 0x159},
+    {0x9007d, 0x94a},
+    {0x9007e, 0x633},
+    {0x9007f, 0x159},
+    {0x90080, 0x441},
+    {0x90081, 0x633},
+    {0x90082, 0x149},
+    {0x90083, 0x42},
+    {0x90084, 0x633},
+    {0x90085, 0x149},
+    {0x90086, 0x1},
+    {0x90087, 0x633},
+    {0x90088, 0x149},
+    {0x90089, 0x0},
+    {0x9008a, 0xe0},
+    {0x9008b, 0x109},
+    {0x9008c, 0xa},
+    {0x9008d, 0x10},
+    {0x9008e, 0x109},
+    {0x9008f, 0x9},
+    {0x90090, 0x3c0},
+    {0x90091, 0x149},
+    {0x90092, 0x9},
+    {0x90093, 0x3c0},
+    {0x90094, 0x159},
+    {0x90095, 0x18},
+    {0x90096, 0x10},
+    {0x90097, 0x109},
+    {0x90098, 0x0},
+    {0x90099, 0x3c0},
+    {0x9009a, 0x109},
+    {0x9009b, 0x18},
+    {0x9009c, 0x4},
+    {0x9009d, 0x48},
+    {0x9009e, 0x18},
+    {0x9009f, 0x4},
+    {0x900a0, 0x58},
+    {0x900a1, 0xb},
+    {0x900a2, 0x10},
+    {0x900a3, 0x109},
+    {0x900a4, 0x1},
+    {0x900a5, 0x10},
+    {0x900a6, 0x109},
+    {0x900a7, 0x5},
+    {0x900a8, 0x7c0},
+    {0x900a9, 0x109},
+    {0x40000, 0x811},
+    {0x40020, 0x880},
+    {0x40040, 0x0},
+    {0x40060, 0x0},
+    {0x40001, 0x4008},
+    {0x40021, 0x83},
+    {0x40041, 0x4f},
+    {0x40061, 0x0},
+    {0x40002, 0x4040},
+    {0x40022, 0x83},
+    {0x40042, 0x51},
+    {0x40062, 0x0},
+    {0x40003, 0x811},
+    {0x40023, 0x880},
+    {0x40043, 0x0},
+    {0x40063, 0x0},
+    {0x40004, 0x720},
+    {0x40024, 0xf},
+    {0x40044, 0x1740},
+    {0x40064, 0x0},
+    {0x40005, 0x16},
+    {0x40025, 0x83},
+    {0x40045, 0x4b},
+    {0x40065, 0x0},
+    {0x40006, 0x716},
+    {0x40026, 0xf},
+    {0x40046, 0x2001},
+    {0x40066, 0x0},
+    {0x40007, 0x716},
+    {0x40027, 0xf},
+    {0x40047, 0x2800},
+    {0x40067, 0x0},
+    {0x40008, 0x716},
+    {0x40028, 0xf},
+    {0x40048, 0xf00},
+    {0x40068, 0x0},
+    {0x40009, 0x720},
+    {0x40029, 0xf},
+    {0x40049, 0x1400},
+    {0x40069, 0x0},
+    {0x4000a, 0xe08},
+    {0x4002a, 0xc15},
+    {0x4004a, 0x0},
+    {0x4006a, 0x0},
+    {0x4000b, 0x625},
+    {0x4002b, 0x15},
+    {0x4004b, 0x0},
+    {0x4006b, 0x0},
+    {0x4000c, 0x4028},
+    {0x4002c, 0x80},
+    {0x4004c, 0x0},
+    {0x4006c, 0x0},
+    {0x4000d, 0xe08},
+    {0x4002d, 0xc1a},
+    {0x4004d, 0x0},
+    {0x4006d, 0x0},
+    {0x4000e, 0x625},
+    {0x4002e, 0x1a},
+    {0x4004e, 0x0},
+    {0x4006e, 0x0},
+    {0x4000f, 0x4040},
+    {0x4002f, 0x80},
+    {0x4004f, 0x0},
+    {0x4006f, 0x0},
+    {0x40010, 0x2604},
+    {0x40030, 0x15},
+    {0x40050, 0x0},
+    {0x40070, 0x0},
+    {0x40011, 0x708},
+    {0x40031, 0x5},
+    {0x40051, 0x0},
+    {0x40071, 0x2002},
+    {0x40012, 0x8},
+    {0x40032, 0x80},
+    {0x40052, 0x0},
+    {0x40072, 0x0},
+    {0x40013, 0x2604},
+    {0x40033, 0x1a},
+    {0x40053, 0x0},
+    {0x40073, 0x0},
+    {0x40014, 0x708},
+    {0x40034, 0xa},
+    {0x40054, 0x0},
+    {0x40074, 0x2002},
+    {0x40015, 0x4040},
+    {0x40035, 0x80},
+    {0x40055, 0x0},
+    {0x40075, 0x0},
+    {0x40016, 0x60a},
+    {0x40036, 0x15},
+    {0x40056, 0x1200},
+    {0x40076, 0x0},
+    {0x40017, 0x61a},
+    {0x40037, 0x15},
+    {0x40057, 0x1300},
+    {0x40077, 0x0},
+    {0x40018, 0x60a},
+    {0x40038, 0x1a},
+    {0x40058, 0x1200},
+    {0x40078, 0x0},
+    {0x40019, 0x642},
+    {0x40039, 0x1a},
+    {0x40059, 0x1300},
+    {0x40079, 0x0},
+    {0x4001a, 0x4808},
+    {0x4003a, 0x880},
+    {0x4005a, 0x0},
+    {0x4007a, 0x0},
+    {0x900aa, 0x0},
+    {0x900ab, 0x790},
+    {0x900ac, 0x11a},
+    {0x900ad, 0x8},
+    {0x900ae, 0x7aa},
+    {0x900af, 0x2a},
+    {0x900b0, 0x10},
+    {0x900b1, 0x7b2},
+    {0x900b2, 0x2a},
+    {0x900b3, 0x0},
+    {0x900b4, 0x7c8},
+    {0x900b5, 0x109},
+    {0x900b6, 0x10},
+    {0x900b7, 0x10},
+    {0x900b8, 0x109},
+    {0x900b9, 0x10},
+    {0x900ba, 0x2a8},
+    {0x900bb, 0x129},
+    {0x900bc, 0x8},
+    {0x900bd, 0x370},
+    {0x900be, 0x129},
+    {0x900bf, 0xa},
+    {0x900c0, 0x3c8},
+    {0x900c1, 0x1a9},
+    {0x900c2, 0xc},
+    {0x900c3, 0x408},
+    {0x900c4, 0x199},
+    {0x900c5, 0x14},
+    {0x900c6, 0x790},
+    {0x900c7, 0x11a},
+    {0x900c8, 0x8},
+    {0x900c9, 0x4},
+    {0x900ca, 0x18},
+    {0x900cb, 0xe},
+    {0x900cc, 0x408},
+    {0x900cd, 0x199},
+    {0x900ce, 0x8},
+    {0x900cf, 0x8568},
+    {0x900d0, 0x108},
+    {0x900d1, 0x18},
+    {0x900d2, 0x790},
+    {0x900d3, 0x16a},
+    {0x900d4, 0x8},
+    {0x900d5, 0x1d8},
+    {0x900d6, 0x169},
+    {0x900d7, 0x10},
+    {0x900d8, 0x8558},
+    {0x900d9, 0x168},
+    {0x900da, 0x1ff8},
+    {0x900db, 0x85a8},
+    {0x900dc, 0x1e8},
+    {0x900dd, 0x50},
+    {0x900de, 0x798},
+    {0x900df, 0x16a},
+    {0x900e0, 0x60},
+    {0x900e1, 0x7a0},
+    {0x900e2, 0x16a},
+    {0x900e3, 0x8},
+    {0x900e4, 0x8310},
+    {0x900e5, 0x168},
+    {0x900e6, 0x8},
+    {0x900e7, 0xa310},
+    {0x900e8, 0x168},
+    {0x900e9, 0xa},
+    {0x900ea, 0x408},
+    {0x900eb, 0x169},
+    {0x900ec, 0x6e},
+    {0x900ed, 0x0},
+    {0x900ee, 0x68},
+    {0x900ef, 0x0},
+    {0x900f0, 0x408},
+    {0x900f1, 0x169},
+    {0x900f2, 0x0},
+    {0x900f3, 0x8310},
+    {0x900f4, 0x168},
+    {0x900f5, 0x0},
+    {0x900f6, 0xa310},
+    {0x900f7, 0x168},
+    {0x900f8, 0x1ff8},
+    {0x900f9, 0x85a8},
+    {0x900fa, 0x1e8},
+    {0x900fb, 0x68},
+    {0x900fc, 0x798},
+    {0x900fd, 0x16a},
+    {0x900fe, 0x78},
+    {0x900ff, 0x7a0},
+    {0x90100, 0x16a},
+    {0x90101, 0x68},
+    {0x90102, 0x790},
+    {0x90103, 0x16a},
+    {0x90104, 0x8},
+    {0x90105, 0x8b10},
+    {0x90106, 0x168},
+    {0x90107, 0x8},
+    {0x90108, 0xab10},
+    {0x90109, 0x168},
+    {0x9010a, 0xa},
+    {0x9010b, 0x408},
+    {0x9010c, 0x169},
+    {0x9010d, 0x58},
+    {0x9010e, 0x0},
+    {0x9010f, 0x68},
+    {0x90110, 0x0},
+    {0x90111, 0x408},
+    {0x90112, 0x169},
+    {0x90113, 0x0},
+    {0x90114, 0x8b10},
+    {0x90115, 0x168},
+    {0x90116, 0x1},
+    {0x90117, 0xab10},
+    {0x90118, 0x168},
+    {0x90119, 0x0},
+    {0x9011a, 0x1d8},
+    {0x9011b, 0x169},
+    {0x9011c, 0x80},
+    {0x9011d, 0x790},
+    {0x9011e, 0x16a},
+    {0x9011f, 0x18},
+    {0x90120, 0x7aa},
+    {0x90121, 0x6a},
+    {0x90122, 0xa},
+    {0x90123, 0x0},
+    {0x90124, 0x1e9},
+    {0x90125, 0x8},
+    {0x90126, 0x8080},
+    {0x90127, 0x108},
+    {0x90128, 0xf},
+    {0x90129, 0x408},
+    {0x9012a, 0x169},
+    {0x9012b, 0xc},
+    {0x9012c, 0x0},
+    {0x9012d, 0x68},
+    {0x9012e, 0x9},
+    {0x9012f, 0x0},
+    {0x90130, 0x1a9},
+    {0x90131, 0x0},
+    {0x90132, 0x408},
+    {0x90133, 0x169},
+    {0x90134, 0x0},
+    {0x90135, 0x8080},
+    {0x90136, 0x108},
+    {0x90137, 0x8},
+    {0x90138, 0x7aa},
+    {0x90139, 0x6a},
+    {0x9013a, 0x0},
+    {0x9013b, 0x8568},
+    {0x9013c, 0x108},
+    {0x9013d, 0xb7},
+    {0x9013e, 0x790},
+    {0x9013f, 0x16a},
+    {0x90140, 0x1f},
+    {0x90141, 0x0},
+    {0x90142, 0x68},
+    {0x90143, 0x8},
+    {0x90144, 0x8558},
+    {0x90145, 0x168},
+    {0x90146, 0xf},
+    {0x90147, 0x408},
+    {0x90148, 0x169},
+    {0x90149, 0xd},
+    {0x9014a, 0x0},
+    {0x9014b, 0x68},
+    {0x9014c, 0x0},
+    {0x9014d, 0x408},
+    {0x9014e, 0x169},
+    {0x9014f, 0x0},
+    {0x90150, 0x8558},
+    {0x90151, 0x168},
+    {0x90152, 0x8},
+    {0x90153, 0x3c8},
+    {0x90154, 0x1a9},
+    {0x90155, 0x3},
+    {0x90156, 0x370},
+    {0x90157, 0x129},
+    {0x90158, 0x20},
+    {0x90159, 0x2aa},
+    {0x9015a, 0x9},
+    {0x9015b, 0x8},
+    {0x9015c, 0xe8},
+    {0x9015d, 0x109},
+    {0x9015e, 0x0},
+    {0x9015f, 0x8140},
+    {0x90160, 0x10c},
+    {0x90161, 0x10},
+    {0x90162, 0x8138},
+    {0x90163, 0x104},
+    {0x90164, 0x8},
+    {0x90165, 0x448},
+    {0x90166, 0x109},
+    {0x90167, 0xf},
+    {0x90168, 0x7c0},
+    {0x90169, 0x109},
+    {0x9016a, 0x0},
+    {0x9016b, 0xe8},
+    {0x9016c, 0x109},
+    {0x9016d, 0x47},
+    {0x9016e, 0x630},
+    {0x9016f, 0x109},
+    {0x90170, 0x8},
+    {0x90171, 0x618},
+    {0x90172, 0x109},
+    {0x90173, 0x8},
+    {0x90174, 0xe0},
+    {0x90175, 0x109},
+    {0x90176, 0x0},
+    {0x90177, 0x7c8},
+    {0x90178, 0x109},
+    {0x90179, 0x8},
+    {0x9017a, 0x8140},
+    {0x9017b, 0x10c},
+    {0x9017c, 0x0},
+    {0x9017d, 0x478},
+    {0x9017e, 0x109},
+    {0x9017f, 0x0},
+    {0x90180, 0x1},
+    {0x90181, 0x8},
+    {0x90182, 0x8},
+    {0x90183, 0x4},
+    {0x90184, 0x0},
+    {0x90006, 0x8},
+    {0x90007, 0x7c8},
+    {0x90008, 0x109},
+    {0x90009, 0x0},
+    {0x9000a, 0x400},
+    {0x9000b, 0x106},
+    {0xd00e7, 0x400},
+    {0x90017, 0x0},
+    {0x9001f, 0x2b},
+    {0x90026, 0x69},
+    {0x400d0, 0x0},
+    {0x400d1, 0x101},
+    {0x400d2, 0x105},
+    {0x400d3, 0x107},
+    {0x400d4, 0x10f},
+    {0x400d5, 0x202},
+    {0x400d6, 0x20a},
+    {0x400d7, 0x20b},
+    {0x2003a, 0x2},
+    {0x200be, 0x3},
+    {0x2000b, 0x2a3},
+    {0x2000c, 0x96},
+    {0x2000d, 0x5dc},
+    {0x2000e, 0x2c},
+    {0x12000b, 0x152},
+    {0x12000c, 0x4b},
+    {0x12000d, 0x2ee},
+    {0x12000e, 0x2c},
+    {0x22000b, 0xb0},
+    {0x22000c, 0x27},
+    {0x22000d, 0x186},
+    {0x22000e, 0x10},
+    {0x9000c, 0x0},
+    {0x9000d, 0x173},
+    {0x9000e, 0x60},
+    {0x9000f, 0x6110},
+    {0x90010, 0x2152},
+    {0x90011, 0xdfbd},
+    {0x90012, 0x2060},
+    {0x90013, 0x6152},
+    {0x20010, 0x5a},
+    {0x20011, 0x3},
+    {0x120010, 0x5a},
+    {0x120011, 0x3},
+    {0x40080, 0xe0},
+    {0x40081, 0x12},
+    {0x40082, 0xe0},
+    {0x40083, 0x12},
+    {0x40084, 0xe0},
+    {0x40085, 0x12},
+    {0x140080, 0xe0},
+    {0x140081, 0x12},
+    {0x140082, 0xe0},
+    {0x140083, 0x12},
+    {0x140084, 0xe0},
+    {0x140085, 0x12},
+    {0x240080, 0xe0},
+    {0x240081, 0x12},
+    {0x240082, 0xe0},
+    {0x240083, 0x12},
+    {0x240084, 0xe0},
+    {0x240085, 0x12},
+    {0x400fd, 0xf},
+    {0x400f1, 0xe},
+    {0x10011, 0x1},
+    {0x10012, 0x1},
+    {0x10013, 0x180},
+    {0x10018, 0x1},
+    {0x10002, 0x6209},
+    {0x100b2, 0x1},
+    {0x101b4, 0x1},
+    {0x102b4, 0x1},
+    {0x103b4, 0x1},
+    {0x104b4, 0x1},
+    {0x105b4, 0x1},
+    {0x106b4, 0x1},
+    {0x107b4, 0x1},
+    {0x108b4, 0x1},
+    {0x11011, 0x1},
+    {0x11012, 0x1},
+    {0x11013, 0x180},
+    {0x11018, 0x1},
+    {0x11002, 0x6209},
+    {0x110b2, 0x1},
+    {0x111b4, 0x1},
+    {0x112b4, 0x1},
+    {0x113b4, 0x1},
+    {0x114b4, 0x1},
+    {0x115b4, 0x1},
+    {0x116b4, 0x1},
+    {0x117b4, 0x1},
+    {0x118b4, 0x1},
+    {0x20089, 0x1},
+    {0x20088, 0x19},
+    {0xc0080, 0x0},
+    {0xd0000, 0x1},
+};
+
+static struct dram_fsp_msg ddr_dram_fsp_msg[] = {
+    {
+        /* P0 2400mts 1D */
+        .drate = 2400,
+        .fw_type = FW_1D_IMAGE,
+        .fsp_cfg = ddr_fsp0_cfg,
+        .fsp_cfg_num = ARRAY_SIZE(ddr_fsp0_cfg),
+    },
+    {
+        /* P1 1200mts 1D */
+        .drate = 1200,
+        .fw_type = FW_1D_IMAGE,
+        .fsp_cfg = ddr_fsp1_cfg,
+        .fsp_cfg_num = ARRAY_SIZE(ddr_fsp1_cfg),
+    },
+    {
+        /* P2 625mts 1D */
+        .drate = 625,
+        .fw_type = FW_1D_IMAGE,
+        .fsp_cfg = ddr_fsp2_cfg,
+        .fsp_cfg_num = ARRAY_SIZE(ddr_fsp2_cfg),
+    },
+    {
+        /* P0 2400mts 2D */
+        .drate = 2400,
+        .fw_type = FW_2D_IMAGE,
+        .fsp_cfg = ddr_fsp0_2d_cfg,
+        .fsp_cfg_num = ARRAY_SIZE(ddr_fsp0_2d_cfg),
+    },
+};
+
+/* ddr timing config params */
+struct dram_timing_info dram_timing = {
+    .ddrc_cfg = ddr_ddrc_cfg,
+    .ddrc_cfg_num = ARRAY_SIZE(ddr_ddrc_cfg),
+    .ddrphy_cfg = ddr_ddrphy_cfg,
+    .ddrphy_cfg_num = ARRAY_SIZE(ddr_ddrphy_cfg),
+    .fsp_msg = ddr_dram_fsp_msg,
+    .fsp_msg_num = ARRAY_SIZE(ddr_dram_fsp_msg),
+    .ddrphy_trained_csr = ddr_ddrphy_trained_csr,
+    .ddrphy_trained_csr_num = ARRAY_SIZE(ddr_ddrphy_trained_csr),
+    .ddrphy_pie = ddr_phy_pie,
+    .ddrphy_pie_num = ARRAY_SIZE(ddr_phy_pie),
+    .fsp_table = { 2400, 1200, 625, },
+    .fsp_cfg = ddr_dram_fsp_cfg,
+    .fsp_cfg_num = ARRAY_SIZE(ddr_dram_fsp_cfg),
+};
+
diff --git a/board/toradex/osm-imx91/osm-imx91.c b/board/toradex/osm-imx91/osm-imx91.c
new file mode 100644
index 000000000000..d5eb13104815
--- /dev/null
+++ b/board/toradex/osm-imx91/osm-imx91.c
@@ -0,0 +1,13 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (c) Toradex */
+
+#include <fdt_support.h>
+
+#include "../common/tdx-common.h"
+
+#if IS_ENABLED(CONFIG_OF_BOARD_SETUP)
+int ft_board_setup(void *blob, struct bd_info *bd)
+{
+	return ft_common_board_setup(blob, bd);
+}
+#endif
diff --git a/board/toradex/osm-imx91/osm-imx91.env b/board/toradex/osm-imx91/osm-imx91.env
new file mode 100644
index 000000000000..9f025234fc85
--- /dev/null
+++ b/board/toradex/osm-imx91/osm-imx91.env
@@ -0,0 +1,21 @@
+boot_scripts=boot.scr
+boot_script_dhcp=boot.scr
+boot_targets=mmc1 mmc0 dhcp
+console=ttyLP0
+fdt_board=dev
+fdt_addr=0x8a500000
+fdt_addr_r=0x8a500000
+fit_addr_r=0x82800000
+kernel_addr_r=CONFIG_SYS_LOAD_ADDR
+kernel_comp_addr_r=0x82800000
+kernel_comp_size=0x2400000
+ramdisk_addr_r=0x8a900000
+scriptaddr=0x8a700000
+
+update_uboot=
+		askenv confirm Did you load flash.bin (y/N)?;
+		if test "$confirm" = y; then
+			setexpr blkcnt ${filesize} + 0x1ff && setexpr blkcnt
+			${blkcnt} / 0x200; mmc dev 0 1; mmc write ${loadaddr} 0x0
+			${blkcnt};
+		fi
diff --git a/board/toradex/osm-imx91/spl.c b/board/toradex/osm-imx91/spl.c
new file mode 100644
index 000000000000..6b80db704322
--- /dev/null
+++ b/board/toradex/osm-imx91/spl.c
@@ -0,0 +1,107 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (c) Toradex */
+
+#include <init.h>
+#include <log.h>
+#include <spl.h>
+#include <stdio.h>
+#include <asm/arch/clock.h>
+#include <asm/arch/ddr.h>
+#include <asm/arch/mu.h>
+#include <asm/arch/sys_proto.h>
+#include <asm/arch/trdc.h>
+#include <asm/global_data.h>
+#include <asm/mach-imx/boot_mode.h>
+#include <asm/mach-imx/ele_api.h>
+#include <asm/sections.h>
+#include <linux/errno.h>
+#include <power/pf9453.h>
+#include <power/pmic.h>
+
+DECLARE_GLOBAL_DATA_PTR;
+
+int spl_board_boot_device(enum boot_device boot_dev_spl)
+{
+	return BOOT_DEVICE_BOOTROM;
+}
+
+void spl_board_init(void)
+{
+	int ret;
+
+	ret = ele_start_rng();
+	if (ret)
+		printf("Fail to start RNG: %d\n", ret);
+}
+
+static void spl_dram_init(void)
+{
+	struct dram_timing_info *ptiming = &dram_timing;
+
+	printf("DDR: %uMTS\n", ptiming->fsp_msg[0].drate);
+	ddr_init(ptiming);
+}
+
+static int power_init_board(void)
+{
+	struct udevice *dev;
+	int ret;
+
+	ret = pmic_get("pmic@32", &dev);
+	if (ret == -ENODEV) {
+		puts("No pmic@32\n");
+		return 0;
+	}
+	if (ret != 0)
+		return ret;
+
+	pmic_reg_write(dev, PF9453_BUCK2OUT_STBY, PF9453_BUCK2OUT_STBY_650MV);
+
+	pmic_clrsetbits(dev, PF9453_CONFIG1, PF9453_RESETKEY_TIMER_MASK, 0);
+
+	pmic_clrsetbits(dev, PF9453_RESET_CTRL,
+			PF9453_PMIC_RESET_WDOG_B_CFG_MASK,
+			PF9453_PMIC_RESET_WDOG_B_CFG_COLD);
+
+	return 0;
+}
+
+void board_init_f(ulong dummy)
+{
+	int ret;
+
+	/* Clear the BSS. */
+	memset(__bss_start, 0, __bss_end - __bss_start);
+
+	timer_init();
+
+	arch_cpu_init();
+
+	spl_early_init();
+
+	preloader_console_init();
+
+	ret = imx9_probe_mu();
+	if (ret)
+		printf("Fail to init ELE API\n");
+
+	debug("SOC: 0x%x\n", gd->arch.soc_rev);
+	debug("LC: 0x%x\n", gd->arch.lifecycle);
+
+	clock_init_late();
+
+	power_init_board();
+
+	set_arm_clk(get_cpu_speed_grade_hz());
+
+	/* Init power of mix */
+	soc_power_init();
+
+	/* Setup TRDC for DDR access */
+	trdc_init();
+
+	/* DDR initialization */
+	spl_dram_init();
+
+	board_init_r(NULL, 0);
+}
diff --git a/configs/toradex-osm-imx91_defconfig b/configs/toradex-osm-imx91_defconfig
new file mode 100644
index 000000000000..69cfac15d209
--- /dev/null
+++ b/configs/toradex-osm-imx91_defconfig
@@ -0,0 +1,153 @@
+CONFIG_ARM=y
+CONFIG_ARCH_IMX9=y
+CONFIG_TEXT_BASE=0x80200000
+CONFIG_SYS_MALLOC_LEN=0x2000000
+CONFIG_SYS_MALLOC_F_LEN=0x18000
+CONFIG_SPL_LIBCOMMON_SUPPORT=y
+CONFIG_SPL_LIBGENERIC_SUPPORT=y
+CONFIG_NR_DRAM_BANKS=2
+CONFIG_ENV_SIZE=0x2000
+CONFIG_ENV_OFFSET=0xFFFFDE00
+CONFIG_IMX_CONFIG="arch/arm/mach-imx/imx9/imximage.cfg"
+CONFIG_DM_GPIO=y
+CONFIG_SPL_TEXT_BASE=0x204A0000
+CONFIG_DEFAULT_DEVICE_TREE="imx91-toradex-osm-dev"
+CONFIG_TARGET_TORADEX_OSM_IMX91=y
+CONFIG_OF_LIBFDT_OVERLAY=y
+CONFIG_SYS_MONITOR_LEN=524288
+CONFIG_SPL_SYS_MALLOC_F_LEN=0x2000
+CONFIG_SPL_SERIAL=y
+CONFIG_SPL_DRIVERS_MISC=y
+CONFIG_SPL_STACK=0x204E0000
+CONFIG_SPL_HAS_BSS_LINKER_SECTION=y
+CONFIG_SPL_BSS_START_ADDR=0x20498000
+CONFIG_SPL_BSS_MAX_SIZE=0x2000
+CONFIG_SYS_LOAD_ADDR=0x80400000
+# CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
+CONFIG_SPL_HAVE_INIT_STACK=y
+CONFIG_SPL=y
+CONFIG_SPL_IMX_ROMAPI_LOADADDR=0x88000000
+CONFIG_OF_BOARD_FIXUP=y
+CONFIG_SYS_MEMTEST_START=0x80000000
+CONFIG_SYS_MEMTEST_END=0x8c000000
+CONFIG_LTO=y
+CONFIG_REMAKE_ELF=y
+CONFIG_FIT=y
+CONFIG_FIT_VERBOSE=y
+CONFIG_BOOTSTD_FULL=y
+CONFIG_BOOTDELAY=1
+CONFIG_OF_SYSTEM_SETUP=y
+CONFIG_BOOTCOMMAND="bootflow scan -b"
+CONFIG_USE_PREBOOT=y
+CONFIG_PREBOOT="test -n \"${fdtfile}\" || setenv fdtfile imx91-toradex-osm-${fdt_board}.dtb"
+CONFIG_SYS_CBSIZE=2048
+CONFIG_SYS_PBSIZE=2074
+CONFIG_LOG=y
+# CONFIG_DISPLAY_BOARDINFO is not set
+CONFIG_DISPLAY_BOARDINFO_LATE=y
+# CONFIG_BOARD_INIT is not set
+CONFIG_SPL_MAX_SIZE=0x20000
+CONFIG_SPL_BOARD_INIT=y
+CONFIG_SPL_BOOTROM_SUPPORT=y
+CONFIG_SPL_LOAD_IMX_CONTAINER=y
+CONFIG_IMX_CONTAINER_CFG="arch/arm/mach-imx/imx9/container.cfg"
+CONFIG_SPL_SYS_MALLOC=y
+CONFIG_SPL_HAS_CUSTOM_MALLOC_START=y
+CONFIG_SPL_CUSTOM_SYS_MALLOC_ADDR=0x83200000
+CONFIG_SPL_SYS_MALLOC_SIZE=0x80000
+CONFIG_SPL_I2C=y
+CONFIG_SPL_POWER=y
+CONFIG_SPL_WATCHDOG=y
+CONFIG_SYS_PROMPT="OSM iMX91 # "
+CONFIG_CMD_ASKENV=y
+CONFIG_CRC32_VERIFY=y
+CONFIG_CMD_MD5SUM=y
+CONFIG_MD5SUM_VERIFY=y
+CONFIG_CMD_MEMTEST=y
+CONFIG_CMD_CLK=y
+CONFIG_CMD_FUSE=y
+CONFIG_CMD_GPIO=y
+CONFIG_CMD_I2C=y
+CONFIG_CMD_MMC=y
+CONFIG_CMD_USB=y
+CONFIG_CMD_USB_MASS_STORAGE=y
+CONFIG_CMD_BOOTCOUNT=y
+CONFIG_CMD_CACHE=y
+CONFIG_CMD_TIME=y
+CONFIG_CMD_SYSBOOT=y
+CONFIG_CMD_UUID=y
+CONFIG_CMD_REGULATOR=y
+CONFIG_CMD_HASH=y
+CONFIG_CMD_EXT4_WRITE=y
+# CONFIG_SPL_DOS_PARTITION is not set
+# CONFIG_SPL_EFI_PARTITION is not set
+CONFIG_OF_CONTROL=y
+CONFIG_SPL_OF_CONTROL=y
+CONFIG_ENV_OVERWRITE=y
+CONFIG_ENV_IS_IN_MMC=y
+CONFIG_ENV_RELOC_GD_ENV_ADDR=y
+CONFIG_ENV_MMC_EMMC_HW_PARTITION=1
+CONFIG_USE_ETHPRIME=y
+CONFIG_ETHPRIME="eth0"
+CONFIG_VERSION_VARIABLE=y
+CONFIG_IP_DEFRAG=y
+CONFIG_NET_RANDOM_ETHADDR=y
+CONFIG_TFTP_BLOCKSIZE=4096
+CONFIG_SPL_DM=y
+# CONFIG_SPL_BLK is not set
+CONFIG_BOOTCOUNT_LIMIT=y
+CONFIG_BOOTCOUNT_ENV=y
+CONFIG_CLK_IMX93=y
+CONFIG_SAVED_DRAM_TIMING_BASE=0x2049C000
+CONFIG_USB_FUNCTION_FASTBOOT=y
+CONFIG_FASTBOOT_BUF_ADDR=0x82800000
+CONFIG_FASTBOOT_BUF_SIZE=0x6000000
+CONFIG_FASTBOOT_FLASH=y
+CONFIG_FASTBOOT_UUU_SUPPORT=y
+CONFIG_FASTBOOT_FLASH_MMC_DEV=0
+CONFIG_GPIO_HOG=y
+CONFIG_IMX_RGPIO2P=y
+CONFIG_DM_PCA953X=y
+CONFIG_DM_I2C=y
+CONFIG_SYS_I2C_IMX_LPI2C=y
+CONFIG_I2C_EEPROM=y
+# CONFIG_SPL_DM_MMC is not set
+CONFIG_SUPPORT_EMMC_BOOT=y
+CONFIG_MMC_IO_VOLTAGE=y
+CONFIG_MMC_UHS_SUPPORT=y
+CONFIG_MMC_HS400_ES_SUPPORT=y
+CONFIG_MMC_HS400_SUPPORT=y
+CONFIG_FSL_USDHC=y
+CONFIG_DM_MDIO=y
+CONFIG_DM_ETH_PHY=y
+CONFIG_PHY_GIGE=y
+CONFIG_DWC_ETH_QOS=y
+CONFIG_DWC_ETH_QOS_IMX=y
+CONFIG_FEC_MXC=y
+CONFIG_MII=y
+CONFIG_PHY_TI_DP83867=y
+CONFIG_PINCTRL=y
+CONFIG_SPL_PINCTRL=y
+CONFIG_PINCTRL_IMX93=y
+CONFIG_DM_PMIC=y
+CONFIG_DM_PMIC_PF9453=y
+CONFIG_SPL_DM_PMIC_PF9453=y
+CONFIG_DM_REGULATOR=y
+CONFIG_DM_REGULATOR_PF9453=y
+CONFIG_DM_REGULATOR_FIXED=y
+CONFIG_DM_REGULATOR_GPIO=y
+CONFIG_DM_SERIAL=y
+CONFIG_FSL_LPUART=y
+CONFIG_SYSRESET=y
+CONFIG_SYSRESET_PSCI=y
+CONFIG_DM_THERMAL=y
+CONFIG_USB=y
+CONFIG_USB_EHCI_HCD=y
+CONFIG_USB_GADGET=y
+CONFIG_USB_GADGET_MANUFACTURER="Toradex"
+CONFIG_USB_GADGET_VENDOR_NUM=0x1b67
+CONFIG_USB_GADGET_PRODUCT_NUM=0x4000
+CONFIG_CI_UDC=y
+CONFIG_ULP_WATCHDOG=y
+CONFIG_WDT=y
+CONFIG_LZO=y
diff --git a/doc/board/toradex/index.rst b/doc/board/toradex/index.rst
index 4020fe5beb2c..1cf52656c31f 100644
--- a/doc/board/toradex/index.rst
+++ b/doc/board/toradex/index.rst
@@ -12,6 +12,7 @@ Toradex
    colibri_imx7
    colibri-imx8x
    colibri_vf
+   osm-imx91
    osm-imx93
    osm-imx95
    smarc-imx8mp
diff --git a/doc/board/toradex/osm-imx91.rst b/doc/board/toradex/osm-imx91.rst
new file mode 100644
index 000000000000..b15c27f2f23b
--- /dev/null
+++ b/doc/board/toradex/osm-imx91.rst
@@ -0,0 +1,116 @@
+.. SPDX-License-Identifier: GPL-2.0-only
+
+OSM iMX91 Module
+================
+
+- SoM: https://www.toradex.com/computer-on-modules/osm-arm-family/nxp-imx91
+- Carrier board: https://www.toradex.com/products/carrier-board/osm-development-board
+
+Quick Start
+-----------
+
+- Get and Build the ARM Trusted firmware
+- Get the DDR firmware
+- Get ahab-container.img
+- Build U-Boot
+- Flash to eMMC
+- Boot
+
+Get and Build the ARM Trusted firmware
+--------------------------------------
+
+Note: srctree is U-Boot source directory
+Get ATF from: https://github.com/nxp-imx/imx-atf/
+branch: lf_v2.14
+
+.. code-block:: console
+
+   $ export CROSS_COMPILE="aarch64-linux-gnu-"
+   $ unset LDFLAGS
+   $ make PLAT=imx91 bl31
+   $ cp build/imx91/release/bl31.bin $(srctree)
+
+Get the DDR firmware
+--------------------
+
+.. code-block:: console
+
+   $ wget https://www.nxp.com/lgfiles/NMG/MAD/YOCTO/firmware-imx-8.32-1991416.bin
+   $ chmod +x firmware-imx-8.32-1991416.bin
+   $ ./firmware-imx-8.32-1991416.bin
+   $ cp firmware-imx-8.32-1991416/firmware/ddr/synopsys/lpddr4*.bin $(srctree)
+
+Get ahab-container.img
+----------------------
+
+.. code-block:: console
+
+   $ wget https://www.nxp.com/lgfiles/NMG/MAD/YOCTO/firmware-ele-imx-2.0.6-c0b284c.bin
+   $ chmod +x firmware-ele-imx-2.0.6-c0b284c.bin
+   $ ./firmware-ele-imx-2.0.6-c0b284c.bin
+   $ cp firmware-ele-imx-2.0.6-c0b284c/mx91a0-ahab-container.img $(srctree)
+
+Build U-Boot
+------------
+
+.. code-block:: console
+
+   $ export CROSS_COMPILE="aarch64-linux-gnu-"
+   $ make toradex-osm-imx91_defconfig
+   $ make
+
+Flash to eMMC
+-------------
+
+.. code-block:: console
+
+    > tftpboot ${loadaddr} flash.bin
+    > run update_uboot
+
+Boot
+----
+
+Boot sequence is:
+
+* SPL ---> ATF (TF-A) ---> U-Boot proper
+
+Output:
+
+.. code-block:: console
+    U-Boot SPL 2027.01-rc3-00354-g9f9109a83957 (Dec 21 2026 - 10:55:07 -0300)
+    DDR: 2400MTS
+    WDT:   Started watchdog@42490000 with servicing every 1000ms (40s timeout)
+    Trying to boot from BOOTROM
+    Boot Stage: Primary boot
+    Find img info 0x?, size -2013265920
+    Download 972800, Total size 973824
+    NOTICE:  TRDC init done
+    NOTICE:  BL31: v2.14.1(release):android-17.0.0_1.2.0
+    NOTICE:  BL31: Built : 10:48:42, Dec 21 2026
+
+
+    U-Boot 2027.01-rc3-00354-g9f9109a83957 (Dec 21 2026 - 10:55:07 -0300)
+
+    Reset Status: POR
+
+    CPU:   NXP i.MX91(31) Rev1.1 A55 at 1400 MHz
+    CPU:   Industrial temperature grade (-40C to 105C) - invalid sensor data
+    DRAM:  2 GiB
+    Core:  233 devices, 26 uclasses, devicetree: separate
+    WDT:   Started watchdog@42490000 with servicing every 1000ms (40s timeout)
+    MMC:   FSL_SDHC: 0, FSL_SDHC: 1, FSL_SDHC: 2
+    Reading from MMC(0)... Loading Environment from MMC... OK
+    In:    serial@44380000
+    Out:   serial@44380000
+    Err:   serial@44380000
+    Model: Toradex OSM iMX91 on OSM Development Board
+    Toradex SoM: 0220 V1.0A (02201000)
+    Serial#: 08994758
+
+    BuildInfo:
+      - ELE firmware version 2.0.6-2449fe9d
+
+    Net:   Get shared mii bus on ethernet@42890000
+    eth1: ethernet@42890000, eth0: ethernet@428a0000 [PRIME]
+    Hit any key to stop autoboot: 0
+    OSM iMX91 #
diff --git a/include/configs/toradex-osm-imx91.h b/include/configs/toradex-osm-imx91.h
new file mode 100644
index 000000000000..f79ca6903f62
--- /dev/null
+++ b/include/configs/toradex-osm-imx91.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* Copyright (c) Toradex */
+
+#ifndef __TORADEX_OSM_IMX91_H
+#define __TORADEX_OSM_IMX91_H
+
+#include <asm/arch/imx-regs.h>
+#include <linux/sizes.h>
+
+#define CFG_SYS_INIT_RAM_ADDR	PHYS_SDRAM
+#define CFG_SYS_INIT_RAM_SIZE	SZ_2M
+
+#define CFG_SYS_SDRAM_BASE	PHYS_SDRAM
+#define PHYS_SDRAM		0x80000000
+#define PHYS_SDRAM_SIZE		SZ_2G
+
+#endif

---
base-commit: e82ab63cb18f9abefde245ac9757e112749dcabf
change-id: 20261216-add-osm-imx91-b-92c14b3b8b40
prerequisite-change-id: 20261203-v1-osm-imx93-add-support-153ffe684454:v1
prerequisite-patch-id: cb06968ecdb4f07b59c81c7a0b802cbb08a447b8

Best regards,
-- 
Matheus Barbosa <matheus.barbosa@toradex.com>

