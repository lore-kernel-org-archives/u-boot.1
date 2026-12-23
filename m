Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D6B606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 08:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tOjUKxsA;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cHo8Z0fO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 05BEC40AE1;
	Wed, 23 Dec 2026 08:49:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J0Kt36BAf5NF; Wed, 23 Dec 2026 08:49:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2A22740AA9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798015792;
	b=YWAIrVr19MrSne/vSRz7HssOIvOlRqgIgVmwehZ2iIWpCi9T4VzvLR/uoXwKII9ruS4V
	 IH0+mtyywILcKvfsD5xSrvEiIVjzN/lPsJqBzeXEwefPTyspQ5p8NVZZkWSsdSjrpL3Z/
	 FRAby32GchjHi2jAI5XDAbeA9zIJovUASkQUk6Mj4+1XAFahjgiZ5sVasyTAbmwJWCqZt
	 qSbkiyHVZBep7vTsdz4RZmUDX+I4efmBGFEcVJK56ccRCtp9DIxqB2boEsNlvn0YiN18H
	 C/wvhUMeKpWjxr5ZHZ5q5+0Ty0jAnImWCtOY8YF1DjwBPXmujk3F8LsTVbPMzT2SS+A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798015792;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=8to0asNfpBsESBxIMIJJeyqzJeTG1i8NTyMtymgCOTs=;
	b=Dgj67viVGCAPApzju0KjYacapKwtxSKags05kez0CL5tgaPSApt6550PYYSn0jQA6ri2
	 bzEnI7zTCEfwzlDZFzBu+55fLmfzwHcbkPoS3LTH0CjLvdjQw8vL5E9ifh9jtA56PPfXC
	 6OIhRcYPxuzc+wxum0QmzlUSSVBunnqSSfvzQCSvOHN5/FcFiaNqCP/0Pa1Gm270YHRh5
	 4I6eEWIbnur8VMuFRIUNSc1D2BDtkVVCiE1iYXQh+c03FJdfndPcfdFChbZDRezJvFaDr
	 Rr15mzUu8WW284/92m6awigTpEFXu2FiT8ssp5fcxeBwFEcgPiLBmxpLxjaLXshsDTw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cHo8Z0fO;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798015792;
	bh=8to0asNfpBsESBxIMIJJeyqzJeTG1i8NTyMtymgCOTs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tOjUKxsARBte6S6dD7mg3IixqzuuhKM4lu5zX6Qmk/3HaMQgaxJrwEVe8tRXm5xVz
	 p7oVkJYRJyQ9v4xOQNNwKOw1CSFV7tvx02lYWeCboPS+RHLBEILblm7cocBIXsbJyN
	 psy3Xx8EMJnCJ5B0HQcq4yA4Kf1zN0dSGLlIh6pZ7xVdAaZoP4V1LKN8coi8OKNdxW
	 t8pCiDiw/qWOsiq2tW4MspYK5ZdJTFHasZNvVC1Q1VMS7ZM45K91XOOkzzdJtLE2KB
	 eKAs0aCQMgQTBT6nxk3H8V/tPOosmIkZno2/0CjX08BITzsEFhjXjpLqFLaqyJwM7h
	 RNy/fShHIQdiA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2A22740AA9;
	Wed, 23 Dec 2026 08:49:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E6650352
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 08:49:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CC40D40AA9
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 08:49:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KT9eNc-dc3Xq for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 08:49:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C404040572
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=cHo8Z0fO
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C404040572
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 08:49:46 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4ee2f54783bso1279359f8f.3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 00:49:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798015784; x=1798620584;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=8to0asNfpBsESBxIMIJJeyqzJeTG1i8NTyMtymgCOTs=;
 b=cHo8Z0fORqjJXmnT1JjjAJfL+PkkOBG98SxmLYxhjKc5v0MUfOKVVOqjPBJ5cm143e
 mNHImwi1olSkAdweMwPpm1KlpLG4C3/i3OfWo0khf55iYaIa0PgdIuOM2K5saLgivO/M
 Iz4mqOHX9eP0TMUMB6BiWbXnGNoGWLv3vSqosUjTFXVJsslPFRA9SA4vZ6Kv7MwuJotl
 KjndEWOQrhTTt0i0I1+kC3uQ1FA/aFslC5jC5fDdExcBtjhJIPkWy5xJUX2uB8pN3uWk
 PMALwL4zzV/u6gjIbpe3IVXXHu6PaOVfA8eGXNYO1SPYrjkACOiezwK8SzcBE8MZoKMn
 3uWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798015784; x=1798620584;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8to0asNfpBsESBxIMIJJeyqzJeTG1i8NTyMtymgCOTs=;
 b=nd2pqo3owO4v2zXWhnopj6XIJmbG5GtFu33/mlrnRqobE6/7ooTVPImB7uQCF3yww0
 A2/bQHEDOh5YX0BbP3IQumBHPxLinypYVcuM5NV2fzabn0z6srUh/4UY/5IfzfUAK+01
 v2zwppWlF8Pd2Dl/n7/24NmVRMdkt4YwBxtWpZK2cG87iVM3vbOWYfhOCAOLS66myGyT
 EPd/muF+6zCzFzgFW3yKObrIwojQl9O2ggJJgT1FdW9ZetoX24BZRbkbg/UQDfERxDXe
 dce5hlA5/N4EFXcmGZlpjisAf812O242FlLKeBJWCHtbbQ1vNDy5oneQHz6P6BEeUJym
 RcYQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH/greTOo1PgCK5ikZHdHyhP1GRB+lROmQiz1pGLP+ziQ6ExlynnOOBn23V1yhNSk87d08etqE=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHdVQva3pb5Y2ZCv5378Zx9pWoGla+ZYEpp0xbfdcWBdTUlt3va
 3eOS7J92nA2ymZHI2inm/SM+fDdang/PDM6CvIAZ71tt4epIsNJD+VkOar3AvttwwiY=
X-Gm-Gg: AZFdTZc9cKUADHhO6vcmZgWg5Qn5x9rL6YuXLrmUB0kT4o559ffcnSqQ5ZKREbF74ZE
 wfNgdipSTMuTxdpVI9uSTl6O4WVjjch42PM1HBXSh4F+2fMrrtYkVA4Dyk6694vdmNx5cryro92
 JVHYTXGVdCwluTHrLF0chTK3i9NVSBbnfbDkB4qx+/VFTSwDx7xkZunJb2xxv/ZXkSXI5R/T0Y5
 ZnjVhLan/hCP9L8/JKKU+Ear8XpHlPNZJDgdArgNVGnlBbB7sizMLyKIdGGeK9Bxs3wrfYxy1Ii
 7vj0mwqVT+npASMhMldmuFXzRp0BA2tqIuG8itEcOBvMP0ZyT/bFHZNwAqhhxDx0gos0jvL9ZfR
 hUGyzEIy9hASBKeAYUxOHjq3Dib588dzGGDtIOaiU3senA8EIBV94dBhmFKKD1mGFHW0fJiRH4L
 tUGdsPfcRdlGPCCURh6psP2v7X8LMvokf2QKyEJRSk7fZm9Hw9Z2uiJELV6PTW5+yOd8es0AmnD
 0bI1/IOFK06kOfF0r3NgPGKH1ds0C+E7QCiFachCu0kyAjIQyWkcJ4h/g1affu5swTqw1onyD02
 3F3mUayfeRkYudfZLvEELe5/FUnE+dmo7PbxQzfpRiAf7ZuKfE8g6ls2QSmWftYwqbDW3plV3ec
 iv2NKPx6DfNFgY5NYEfANt0JVeeUutNzfxVRL6uCcxAvxX7AMHvNd6KqjbGGhAF0BROremqPh+1
 W9tQ2Bg3/MBM8dvrkUnZf8YqiWbKl/gFs=
X-Received: by 2002:a05:6000:430c:b0:493:28c4:331e with SMTP id
 ffacd0b85a97d-4f00dc01077mr7672651f8f.28.1798015784299; 
 Wed, 23 Dec 2026 00:49:44 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef8425c812sm24531013f8f.24.2026.12.23.00.49.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 00:49:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/4] clk: mediatek: reject negative clock IDs before
 the ID map lookup
From: Julien Stephan <jstephan@baylibre.com>
To: David Lechner <dlechner@baylibre.com>
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Tom Rini <trini@konsulko.com>, 
 Arnaud Ferraris <arnaud.ferraris@collabora.com>, 
 u-boot@lists.u-boot-project.org
In-Reply-To: <20261218-mtk-clk-mux-index-check-v1-2-5923f0b60818@baylibre.com>
References: <20261218-mtk-clk-mux-index-check-v1-0-5923f0b60818@baylibre.com>
 <20261218-mtk-clk-mux-index-check-v1-2-5923f0b60818@baylibre.com>
Date: Wed, 23 Dec 2026 09:50:15 +0100
Message-Id: <179801581564.183772.1792682139725402534.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798015818; l=1261;
 i=jstephan@baylibre.com; h=from:subject:message-id;
 bh=He1zsv4h6N9+Cn5UmPUpfl72ADWJ23X51IBd3HmPFmc=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgphAWFBQbyQxHwqbCvwEwIl9NQxnNa
 Ewt+3w/AUXP10QAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QDWECarEyWDbJaj3snBCrHmSEhgJO2AKbYBo22ms3BLpgNxxdwiDzfbeYr+n8oehPwbD6KC49dL
 j02riZmH/HAo=
X-Developer-Key: i=jstephan@baylibre.com; a=openssh;
 fpr=SHA256:PPc8djUi3lnQXuiRHH4CZ/icbEYOsksrEsOV7pDEmZg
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Return -ENOENT from mtk_common_clk_of_xlate() for a negative clock ID
> before it is used to index id_offs_map, instead of reading before the
> start of the map.
>
> A negative ID reaches this function when a mux parent lookup resolves
> VOID_PARENT (or from a devicetree clock specifier of 0x80000000 or more).
>
> Fixes: b1358915728b ("clk: mediatek: add of_xlate ops")
> Signed-off-by: David Lechner <dlechner@baylibre.com>
>
> diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
> index b5c2a499a5f..696ff46ef4e 100644
> --- a/drivers/clk/mediatek/clk-mtk.c
> +++ b/drivers/clk/mediatek/clk-mtk.c
> @@ -110,7 +110,7 @@ static const int mtk_common_clk_of_xlate(struct clk *clk,
>
>  	/* Remap the clk ID to the one expected by driver */
>  	if (tree->id_offs_map) {
> -		if (id >= tree->id_offs_map_size)
> +		if (id < 0 || id >= tree->id_offs_map_size)

Hello David,

nit: I think mtk_ext_clock_get_rate() suffers from the same issue, but if I
am correct it should not be hit. Maybe worth hardening it the same way
for consistency?





>  			return -ENOENT;
>
>  		id = tree->id_offs_map[id];

Reviewed-by: Julien Stephan <jstephan@baylibre.com>

-- 
Julien Stephan <jstephan@baylibre.com>
