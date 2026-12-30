Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9C6606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 19:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Cw94q+aO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQqBW3IN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 71196606CE;
	Wed, 30 Dec 2026 19:18:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UqUZZxoIIg0i; Wed, 30 Dec 2026 19:18:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org BED7460668
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798658291;
	b=MFrzbGNdVh5/z75dbdYsYWHaCJ2KlGYaaNUoDDyOTnOnI2ic8n3cwX8hA9gdrMzcVMq1
	 WvgICr+YmKyJsaMRusdb3Pphz5EAUZohn9RD+gd6IW8aPnwyk4YihwfaW1APGUQNRutv0
	 wrsjuewOdWhcGecyoew+OBqq0diGZQrbFGTKEBu3Ut6zG6PBPExMT43oHe+h11lnsfCMC
	 vre8hwHwvotXSizj7B9yDIzE+dNbExuW7Lxgj3s0We6JX8+EKoWFVtr+oZQm/Jteg/i14
	 7PkbpU+g5+VYWG7wi7cOZKRIDtImfcmljkQmPbJJohtKoUjVqCpi/FlQblzEXZPrzeg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798658291;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=2SeeZ4822ldhMs31IfSrSg8eNBdsVhgjrs5sp+GWXE8=;
	b=Ic182wvjHqMcaMR6BP2u6ceAHcx6MdhQPvz1Lwy5+PSTeuxUX1bQsbZuBCkySHJLxGB+
	 2vGImrKHwsIS4T0c+Nn4b2mldX3OKSfO5Qg02FFF6Nv6kpZZ35ZvpjONAlU8dDS9rZ6lQ
	 gDjg/6Fjlw60PLMxSYwjuZOYcUfF052aIYni4uVhFwkH2FARn0XMToSPCbPU/u5m3XFLR
	 AYPnrmlRdisCklQn666raWjfGpF4k0Q7it0KF6s0VJlzVvC/nVune27kyi0WcSfFkJjHw
	 Q7Thl7Xlt2OagNDekl/bKRdLl9o1GyZZVC+H9z/v9w39zeZL9Qf5j1F3iGJurNiwM5A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798658291;
	bh=2SeeZ4822ldhMs31IfSrSg8eNBdsVhgjrs5sp+GWXE8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Cw94q+aOsiluVMU/n9EJC0ZiPPZds+7OnjZxrUCy3SyW8mwU3ioBstwxy7x56VmTp
	 TWJrdmDQOvy71d7aU5efbsb8pqEDDph/crnco82VY5bkrR59KyByUGGdl/ZE2PDh6A
	 BnqGfvFpzqqCgWGCUOubn8xaHFmyWJ28Mn37RHyIDfKk+WBeaEUFlCpTNHf2qF3Q04
	 2Uno5seXy2fQMBcF5c3X1jqfL+NAV18L70rlFJTI3G57L24IOFXu+n8F9dF2dzK6Fx
	 5U7K86bgpcsON8vOC93zTWF8VODqvtggf77zox9U7EPgnsjFaxAKIDfOtbmu7ZfwY4
	 xAlbZAMfNcs1A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BED7460668;
	Wed, 30 Dec 2026 19:18:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 44AFCD3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 19:18:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2A7474007C
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 19:18:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yXPoXS7dxR_I for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 19:18:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 260914005B
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::12a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::12a; helo=mail-lf1-x12a.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=EQqBW3IN
Received: from mail-lf1-x12a.google.com (mail-lf1-x12a.google.com
 [IPv6:2a00:1450:4864:20::12a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 260914005B
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 19:18:08 +0000 (UTC)
Received: by mail-lf1-x12a.google.com with SMTP id
 2adb3069b0e04-5c565597922so5553059e87.0
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 11:18:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798658287; x=1799263087;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2SeeZ4822ldhMs31IfSrSg8eNBdsVhgjrs5sp+GWXE8=;
 b=EQqBW3INvsCS+sKWuhdTdSQ++ATvecaoW9Dx1IKPGZyUZKCBEyCVMkHzEtAIF2QMPT
 +tQYWJtfwTS/DazBlN3kb0HFzv4xEdD7VXVDbJdZ9TrJ8sznVtbkmRM//mw2FVhxfvW/
 fJd4AXx08ODCzWhF507iPz7It1j9XjCN8TLX3GYhvc86rPZe2WQOfyBbp67dWyoG9Pft
 pEa6Elkv5w+VssiPqj8lSdKWEk+N660NqdRB1jUgnLCAZzeokCsIzrjs84BtsHdm0MHq
 a3/RWf09ISNovExfbV6qK+fCFEY+DWZnfJ2Z2O4YHJ6lVZDJdbgwNGHPxhChjZlRO5Mm
 WL4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798658287; x=1799263087;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2SeeZ4822ldhMs31IfSrSg8eNBdsVhgjrs5sp+GWXE8=;
 b=N0hGbMjQdc2lPzFaZIGvqvgOC8Pdjj5QPSvQz4k7/gyEEWL+QS1P7EVja2xAaXZv77
 Vq9hd+MulZf2o7kcMwhyG2Oo7up/MMlFm8v/r71qaS95ImMZk5gLFTViKP+IIgGfqvGp
 bOMgBQGkTmDmSulkte0ym3bqkk0kqrNkeZuaE6wKPOW9Mg9gLKrk47AWAB3qcCJSxnBR
 tZFH460rK8YAqciu8kkfKpnf0yh29ZFGTMZX9brR96VN8J9lKPtvoPfltKsfDTnSbcw/
 N+XK2NC09eFMaaysso0Vm/tlsYH+w0T45HTRxt0CZbzSwqfWUBfJvWvqDlFyq7TE64Sw
 azCQ==
X-Gm-Message-State: AB4q+uG3p6GWox9xnfkQfeYm3MJx/Bq3XPJci9MKmIZKtKLY9RB2wVkN
 x19tfrajQz1yu/7ND2QLYdbAjNHA88GNHzUu2ipRI9Yw7WC8FZHOy7lVo7SlcL/Jm/eHb9996CD
 KpJVaqfwfR+vxs0NmnCkbf9WNx8HGoZM=
X-Gm-Gg: AZFdTZeKmGctbKi3bv5lLChM8t8glARtW/yo4v4DaFnWEDo/GpPCx2LUwoVEf15uQQ4
 /UgMJePF5tddJ/3O3qRt1pK5yqlUYB5lhACVuSp2ZoNFLlwTugokYzUZ7qLx6wf8AYesU/eVD2C
 EJnsLSTl7mvDeUJW+HT6YM/H9CFY73ESjBZ0Z4FrCyMatXulGbwbebEWqCau8wafGU7xp8V7k0t
 wk7yen2EII1Zz8hrdQIyMaMmX53HbxQ0xNqmjYK2vC8OAXk+Ouusz1K1ylBfLt8ibdKCjxjXKSO
 8fIBrZ2u+OM8M0W7Rq9766zXs8JtCrH2JweAsfKUv1hKj7dltPp8AosJHn6SDh/kRBM2qIvbH8z
 wpQUsPixCPBHJNi3ZRuRPwtEr4ScJGg8bLZfsbIbV9QdhMnm58dqo+ylhdf2hYHguvBUqpe9Ieh
 6WL+Fc8jvdLVjYKTlIpPmtg6L85wvyVXrzvQIPHNPtTUbFEq0=
X-Received: by 2002:a05:6512:1194:b0:5c5:f637:e35 with SMTP id
 2adb3069b0e04-5c5f63710b4mr3183447e87.59.1798658286594; Wed, 30 Dec 2026
 11:18:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229201006.465386-1-dario.binacchi@amarulasolutions.com>
 <20261229201006.465386-2-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261229201006.465386-2-dario.binacchi@amarulasolutions.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Wed, 30 Dec 2026 16:17:55 -0300
X-Gm-Features: Aa3M54ryZwmnnZZmB7B0s78rI9y01dUIpDcrDS7kVxLzhBGOsBxDCPj4cpigbJM
Message-ID: <CAOMZO5CZ2GjU==-GX3BLcksWj+Ej=+MHjwmhJCg_7bLXqH38Xg@mail.gmail.com>
Subject: Re: [PATCH v5 1/7] clk: ccf: enable the critical clocks when they are
 registered
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: u-boot@lists.u-boot-project.org, linux-amarula@amarulasolutions.com, 
 simon.holesch@bshg.com, Peng Fan <peng.fan@nxp.com>,
 michael@amarulasolutions.com, 
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 5:10=E2=80=AFPM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:
>
> CLK_IS_CRITICAL only prevents clk_disable() from gating a clock. Since
> nobody enables a critical clock, its parents don't account for it, and
> a parent shared with other clocks is disabled as soon as its last
> non-critical user goes away, e.g. on reparenting. On the i.MX8MN this
> turns SYS_PLL2 off while the display clocks are set up, and the system
> hangs.
>
> Enable the critical clocks as soon as they get an ID, as Linux does at
> registration, so that their whole parent chain is accounted for.
>
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

Reviewed-by: Fabio Estevam <festevam@gmail.com>
