Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C816E606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 14:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IUCNNXLk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cf7RjCLj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A3783606D7;
	Tue, 29 Dec 2026 14:25:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4jDbpsDzaItk; Tue, 29 Dec 2026 14:25:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org F12AC6071A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554330;
	b=V/B9RP6dN1MEiAS3MglpG2IvHVTEU/qyTJme3GzpFHAYWz2T6TYFwJixjc6sTj4jJdyc
	 8ekd2FYfSelYuu0bD7rqdcme4Ce3ChJs8/ilc9wNZyJPe3W7MnOOwQLO1IA/7/teK+C8a
	 yP8tthkT3B+y2Yru3ygnCvotd8OBJy4aU6Rmk2r4KcGFQ0Fva9jYKe8UNcHX/MXDtusX3
	 +foOvfsuxSrIIrJ4Ugw95+KsHmKOs+N6elTWlrswsBiNbFrSR31vmYVaUPGN63R7n22tZ
	 QMKIYfOXsBUK/77V1imqha9zXsI1436GD3PO8H5Impv9u5SJjmygUpeKx2J+nw1AJ1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554330;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:X-Google-Original-From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=xbRtXF0/2t/VfRXPjfHK5Z7bxStj7Ki6Oh30LhJ410Q=;
	b=dJdg2QWO+4+e1yxZDB4W10K8FGBdiY8KM3ceIzNWgbNn5hMuWEtFqhJgBQi1uThw+SBz
	 ibS65Q47CVPyUwh9EPC4LLlUVaMxp36Oi57mGhbw0gyUrA81BM1rE2Pqvh4VoUzd9nz12
	 xOPtf2jDVjqcu8icv2NZF4Nix4AuPnxVNRruAd3Qb971L5VPVCHBj6nhQ7cxNA44m27YX
	 4Um6WItR1w5FVTLayhVH1CNWzzQ8AS8N5gq2O0monUQKREZJ880Exbc9igT0xTV+d38HY
	 icmtU3YaaJ3VGuSLm6/zy5Qwi4IeJ97AIY6BXMjh1foNwBXfdEhA0OoT2Epf+5Zmn/Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798554330;
	bh=xbRtXF0/2t/VfRXPjfHK5Z7bxStj7Ki6Oh30LhJ410Q=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=IUCNNXLkzU5JT9AXnbbet8JKa2Kc57s7M9ocQejeMOAq56STbZdvJhE2vxe4RUvNf
	 zVErlvLwAUOju8nfMBtCBDDsAaJ8cKM4TYqkjiy41Y7hdg5CqS0gulBoQHHCo8tKl2
	 uR8UkWJnFhcjF9x9eu+/Y2dpvz8n7zfh138t97shn6mxshLeX+9Ini4tsTczwF6Rg3
	 3eo2L4qL9Uu/SPjR8tU3G5Nze3CU/3u4h//XKN42Fh9EV8WwO0RgFUt4gscugsP2pG
	 AsR4UBV2IgegkgWl6m7jcPo/eZIPd8+RVDy8cu2rET4331CA5V25hsdYWTs7A5iOAR
	 nB8ANI8Za/Xog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F12AC6071A;
	Tue, 29 Dec 2026 14:25:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C79F849E
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 10:59:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B893180C5C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 10:59:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KkQprNEvSX2D for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 10:59:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DAC3F80C4E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=boewingloh.linux@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=cf7RjCLj
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DAC3F80C4E
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 10:59:42 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b76bso2768807f8f.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 02:59:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798541981; x=1799146781;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xbRtXF0/2t/VfRXPjfHK5Z7bxStj7Ki6Oh30LhJ410Q=;
 b=cf7RjCLj7qGdhsmlX1qVxke5Mk37D/7VZNiZoZKCQmu33Ykz698dUPELUJG4f7VJlv
 vgQdBUI5mRFnaoLdp8sv7CFZcHnxI/O44sacEPZvJOEk3pammkptjkssbnF8W/B7JmSn
 Ig80CkXNPeZVJEqQFsl23C1Rv8PfFWyb+QPIePLOf1zOci4IAbYzOJw36R5YG2gE5euq
 XeELe+/4+ggjoiIGkxJMbkgZ0WQ3jvKOfjENe/pXW6cGKVa6b0yrZCBnODqVUZoDduim
 uTdwAFaVue44NPah7LWafVxNGYnhNGFhYYngy/5me/s60mLivLtvrYlze+W6tl4LzZGc
 8d1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798541981; x=1799146781;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xbRtXF0/2t/VfRXPjfHK5Z7bxStj7Ki6Oh30LhJ410Q=;
 b=PBk6fhyuElRTUGMkNqTJqNm5+fe96fALyEOArvsoKWBpTRQ3UF5B3mzzxzB0HggD49
 V9oti2F+ShGfxvFmangnRpjY9k9kiXSUghdpT+Zn82RrhWFJ93KLEYScj5lOqvDORPrS
 oCeT2GXjnHlNwd/tjG7u3cu1nAqd05T/9BVb7hHK8+y/NM1+prq+aIhe+sn21WavsqVM
 G3joIivRcDOlJfHq6471ogNtwBNS9kcmeNkKaZQIFLPqu25qk/l9j5hOf29rDJKopl90
 bLYxsbK8MK6Dk8X6JKrBXsuWJ2aFjlZ3ixXKP4FOyekWHP889P3YN8kcD25Exjs/m2VK
 ynaQ==
X-Gm-Message-State: AB4q+uE526nRMCt3fW5NdRF6X+JnH5PPq/K0cCDH3Zk6V3bvIphV6lz/
 FCYroWEds6cjw6CZpnZFKriZtFSkkxUo+HSA0/KdQgSsmXiNHxJQ+tWtTc468w==
X-Gm-Gg: AZFdTZeKHrstJkYfh93DVjusAqVTiqZkEm2+0n9PGzgaSx+qIL7j/pyIpwa3MIAJ3Dn
 V1zRxGKEnlmr/+b0G2Y4319j3GEXm2e6VHcdrVtTIUNoHlkCorpgPn9KTSI61IvM0TtE1nFaIRf
 hjh3wP/zsL5tprqOjlnrsMIcKMTvk+C1hsSAHnbhG9abANwpAOq6AZ2+eDeI1hv5aXlHdZMvUi8
 Qi6jEakrCKDp8MvuBErnv9/LOOwCoIlEmxKVqMy4psy1edlzkv68HXgs7/Xd0TDhejC88XxrPRA
 +MmxCY7TmpAfigqmQdyv1hjSv2MFoSytkTwHdsaMidO683XbXlbu7942g4Bpt/Xc9bmUVbJUvhd
 8aSeZ4uE1SObZo7jZ81C3+PYWqqgJJsvE2srlFlgFmeBN6R7CFnPUcElnUEr7iMgr+C290umimF
 2T025MKQjzUEDLaALgjt5SmBrFstlaURf9Rg+92rzYA6sghTYAXzhRQinDn3ZjMCCqTB2EZdnZM
 An7cymtv9qg5L2163irkFv8Ihna7DeWYwUFk5psAbvgFERCxDBSICp3WRBAn3psQj4I/tcZTf0m
 sNZRplj+UjEzgx1vjhNEfkh3Pk5Z26QZX96qZvzmdQv1pV2z3LRjsTmldz64tDgsJ0XewNOm/Fx
 qO73uZ+cjTKS2mj48SUaoDqOWaq4smXU=
X-Received: by 2002:a05:6000:1845:b0:4f1:4df7:5270 with SMTP id
 ffacd0b85a97d-4f14df752f4mr27233524f8f.32.1798541980626; 
 Tue, 29 Dec 2026 02:59:40 -0800 (PST)
Received: from BADEWNB000569.beckhoff.com (p4fe4d45d.dip0.t-ipconnect.de.
 [79.228.212.93]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efc12e8f12sm58207601f8f.37.2026.12.29.02.59.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 02:59:40 -0800 (PST)
From: boewingloh.linux@gmail.com
X-Google-Original-From: f.boewingloh@beckhoff.com
To: u-boot@lists.u-boot-project.org
Cc: raymondmaoca@gmail.com, trini@konsulko.com,
 =?UTF-8?q?Frank=20B=C3=B6wingloh?= <f.boewingloh@beckhoff.com>
Subject: [PATCH] smbios: leave room for the terminating NUL of sysinfo strings
Date: Tue, 29 Dec 2026 11:59:39 +0100
Message-ID: <20261229105939.10468-1-f.boewingloh@beckhoff.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 29 Dec 2026 14:24:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frank Böwingloh <f.boewingloh@beckhoff.com>

SMBIOS_STR_MAX is the maximum length of a string, which matches the
64 significant characters of SMBIOS 2.6 section 3.1.3 (see also
SMBIOS_STRING_MAX_LENGTH in EDK2). The buffer used to read a string
from sysinfo has SMBIOS_STR_MAX bytes, so a string of that length
does not fit and is silently truncated to 63 characters by the
sysinfo drivers. Add a byte for the terminating NUL.

Fixes: 07c9e683a484 ("smbios: Allow a few values to come from sysinfo")
Signed-off-by: Frank Böwingloh <f.boewingloh@beckhoff.com>
---
 lib/smbios.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/smbios.c b/lib/smbios.c
index afde6401ae5..36ae48aac09 100644
--- a/lib/smbios.c
+++ b/lib/smbios.c
@@ -361,7 +361,7 @@ static int smbios_add_prop_si(struct smbios_ctx *ctx, const char *prop,
 		dval = NULL;
 
 	if (sysinfo_id && ctx->dev) {
-		char val[SMBIOS_STR_MAX];
+		char val[SMBIOS_STR_MAX + 1];
 
 		ret = sysinfo_get_str(ctx->dev, sysinfo_id, sizeof(val), val);
 		if (!ret)
-- 
2.47.3

