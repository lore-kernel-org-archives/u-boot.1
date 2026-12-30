Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B896606A683
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 19:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zSkF+GFw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D2o3Unw1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9B329405A4;
	Wed, 30 Dec 2026 19:30:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4s4n3SYFzOtT; Wed, 30 Dec 2026 19:30:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 282D9403B3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798659041;
	b=bDugFSdvjPrtDOh5cYVMIBmgO24lxJcF9iRzD4YScv2MgCQSL8Jv+yHmefC6j80n/AN5
	 DHFA2sT221opGJ4groaOpfM1XGUzvDAk0rDi7PXtN0CaeSw20A0vjpC87Obivd7JVl0r3
	 S5pws28M2KMQGY9FxGzkMHpO6Rr7v3GPRWEncmnu/adRT+sTleGK3Txxwghl6cOIVN4pl
	 Pg7nP6cPKYW+A3fu6EwC9Z37EfMke3xiYSTq8i+jbVnuzbMs32VdrgbzFUpTBdebYuWPM
	 oyD7+tMbA6ymTmIGl7ukNSFW3sN2QWiMhzjkoEBRH3Dgqo9azht2vXkUH6UnYFLGZyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798659041;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=V+hlpc1f7/f2AjiHXspj9RRZBUuNx5/wvUAACJ8WSEE=;
	b=l0H+YGMMXVVGFA3JcD0SFOaiDZnxy5kOxcdMpUDDgeO4K/PfzW1FbDzDVGa9siDP/KNT
	 fYSmMDgU3BiY173VIOpGcqA4k65sRELtru45HXzg9yqYh5D9zfRtkRnziGqWXmD2iiROa
	 iIAhrdZQ/+StHOTVX2S/ycgz4Htrza6U0V9wjIySEzy5PpPEB1O7VMI6FEa2pPstXvCiX
	 9vewzeFKdXMbxfPR8Uj2uoaxZVAsMQBXd83I9RkfozuF8LsG14cvI5LdPUFLYDysuKsBG
	 W15A702mjwTb0P2dOfJZxasnUBMyiietYDFhpCqjkc/qJGkiTWlulUm6/sMjp/35B9A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798659041;
	bh=V+hlpc1f7/f2AjiHXspj9RRZBUuNx5/wvUAACJ8WSEE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zSkF+GFwBw0EMNbmhsGDXXKrry/+8+2HBI/z6HKIp6N5umain2ZLWAfTQ4/j7lIiA
	 14BwjlnabUVrZaYh/y+arKtVq1HMze5PlmqdfaGuhTG+SYDMP0kcOS2syAUHg3KDDI
	 EGeSSbam9X4BJZAk/GukeqSp4FyeFkDTCQnLatHXV/pzkAcwWCrVKFUeqOW42KCOMf
	 t/A7PUq3m3MYboAcMuzT2B3w2rJEpObRM2aFDfiVRM+kZlXsyjbnLTLfV/RnkifDdT
	 O//SW5JwN2Gkw6EAWQQ5GGQnI/1SLtAFv+KkIPA7md7H/aVXZZpuSiEvXwjCX4urJM
	 cq5QA6SEmUaGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 282D9403B3;
	Wed, 30 Dec 2026 19:30:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A2482D3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 19:30:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A0101606BD
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 19:30:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LJ85nia1cFGn for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 19:30:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A5DCC60661
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::136"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::136; helo=mail-lf1-x136.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=D2o3Unw1
Received: from mail-lf1-x136.google.com (mail-lf1-x136.google.com
 [IPv6:2a00:1450:4864:20::136])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A5DCC60661
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 19:30:38 +0000 (UTC)
Received: by mail-lf1-x136.google.com with SMTP id
 2adb3069b0e04-5c5a4012fd2so5738700e87.1
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 11:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798659036; x=1799263836;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=V+hlpc1f7/f2AjiHXspj9RRZBUuNx5/wvUAACJ8WSEE=;
 b=D2o3Unw1ZmdRWPgfdcLbTRG4gNCRl3sYt6eWvgIgn/Gn92AnKfrB8wy1AoXE/CF/vA
 selZhqa3/T0a4jAuNzEYcEzGkZkCnudxiAEFZiRJ5aZxJd/2ZkwzVbuu+iuS3IB2QVIh
 9/Ir+ybfZIvUXTBAE5uWR9zMPlv5OGq7TqAGhZ9OCoenhjO04gt8utmbf8uau345dVN3
 000VQ2p0LNMcXrx9GKBdfW8+dfD7qOtsohoGPIcS2nUEWN3Q482RAnYRt02mp4zuZCuX
 EL2macoyp7MIeSloRAPPDEy4eftdotlFAJtk/gy+ZkHYtECgO2PnFVZtZ5kQtzTXXk2N
 Mc+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798659036; x=1799263836;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=V+hlpc1f7/f2AjiHXspj9RRZBUuNx5/wvUAACJ8WSEE=;
 b=Ft2E4Ert0kUceZZsFS9vEzKTZIcorMvjEU+4iMzd6KejnH1YdTt6k+VXStgkoG4sex
 ERhJV05PSd9y781pZgkZaUzXPYDN15EFOSgxyKr3E/6RO9jO9BFcywqSbAVca/cGhrc+
 shQmYtHN/EyN+dlfwaJrG671appFDTvgx68diPfXljCh4H9hVTQ4dfmqRab/ivc7llmV
 VQ51hY50+pXUp63neQcjKuk/gmP48dB5RiEXE3plP/xKSmJfaoE258l3pomgUH9pBBne
 o1PEsbUMg7thJy5Xqhmx/bsbGMz95v4S3Ml/mX9h7Gr0bxFFfp2mbcbZ+ZO3UVpSHoeD
 h5sg==
X-Gm-Message-State: AB4q+uHcNZsbt6opV/IMMXR+UurVz8M5+/JUcUHHlpk0OqkS3k8f4/ZU
 3iAlXc7M/YW9v14UHWBbcl/1jMBDuovmFvVOzJM23BSohPyEp//KIdPx5Mc0Hlc9dnvK011jE+q
 YJRT1Iid7I2MRWlpISQrgkBT5uPjmuVI=
X-Gm-Gg: AZFdTZdlJjbbXcJ1gdviHPIiVyDyPzVdwtsWmdRFyfWt+KAP2JHn0NlZcfrj8tOCom8
 84FJCi7gBfHa5Jz0SxtW01feA3JBsW3b50ZD/d3QtQ77rMlISHLOznN0P9qZp5EqId0xXI0GqHb
 gkPLDXF4CyaYq0lujDSbECUB+Ygil7xPX+O/gc++RAcVXbhTvnVNGbPFSVXdKaM291owAlov++d
 bbI2tLnJI0lhjIEhEdewrIyX/niv00R6idRhwND28VbQw/Pq50mHXXXJkJVcDJ/pNLQdSAjRTfb
 PVpbsAeeFa+NfS1++LG6OoIjq4Do7rAHGxCvRebuVEDhD8rXe0KCWHtDcS4Ejzzumvt2ld0ZYkO
 +qSnIDYmoz+qCBnr7j19Q/C13gcXifvLFORDDT+PalKCN8EeAaMZe9OvXs6zevOZ5GvM0RvC54h
 NYTBNeZ6C0dzDA1Y4gOw66ZmSbtk1BihE4DvjfC7pDSWDCwneV
X-Received: by 2002:a05:6512:398f:b0:5c5:cd7d:efdc with SMTP id
 2adb3069b0e04-5c5cd7df219mr4858157e87.43.1798659036309; Wed, 30 Dec 2026
 11:30:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229201006.465386-1-dario.binacchi@amarulasolutions.com>
 <20261229201006.465386-5-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261229201006.465386-5-dario.binacchi@amarulasolutions.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Wed, 30 Dec 2026 16:30:24 -0300
X-Gm-Features: Aa3M54pOOWMscCh31wd9-8sw1ze1v-1XxWE_73J-9TqGP45CaofBmEusEWnP31o
Message-ID: <CAOMZO5DgHea0Esch9Oj+q4MwV7P+P=ikMeZJTWK+0eCn28vCHA@mail.gmail.com>
Subject: Re: [PATCH v5 4/7] clk: implement CLK_OPS_PARENT_ENABLE
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: u-boot@lists.u-boot-project.org, linux-amarula@amarulasolutions.com, 
 simon.holesch@bshg.com, Peng Fan <peng.fan@nxp.com>,
 michael@amarulasolutions.com, Lukasz Majewski <lukma@nabladev.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
 Tom Rini <trini@konsulko.com>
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 5:10=E2=80=AFPM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:

> +       if (clkp->flags & CLK_OPS_PARENT_ENABLE) {
> +               pclk =3D clk_get_parent(clk);
> +               if (IS_ERR(pclk))
> +                       pclk =3D NULL;

Should we proceed with the rate change if we cannot resolve the
parent of a clock marked with CLK_OPS_PARENT_ENABLE?

Also, the existing parent enable path in clk_set_parent() tolerates
-ENOSYS, whereas the new temporary parent enable path does not.
Is this intentional?

For the sandbox tests in v6, could you please cover both rate
changes and reparenting, including failures to enable the parents?

It would also be good to verify that the parents are enabled during
the provider callback, in addition to checking that the reference
counts are balanced after the operation.

Thanks
