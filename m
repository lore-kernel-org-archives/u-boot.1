Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788C9606A31F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 09:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZMs9DO2X;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GC1viv/2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C988340ED4;
	Wed, 16 Dec 2026 09:03:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aSIoHd84AwfJ; Wed, 16 Dec 2026 09:03:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3419540EC7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797411783;
	b=MEEjze//gPh5dwjr+Czxi86VOUXaXtKzKYg33fI0JpK3UvVXl27IJeMP9ex282GUj+fE
	 2QiuAomn/vNRr82bM+opbRHlwnJq5eldx5gUV/N8uvVHS4UzK132HU5dGpqpaC98PpKeO
	 FM3a5zoheNYn3s4Us+h7r5icRMDrKDQsvSuBS39rmoAmHtYDla6Cy2EaYFTzC02KMySHQ
	 zA4REMzV5YySLowJE/Ce9MCizAeuj7s951yn5m/yihke/0X1yuDMstg0Hi2ICQNYTKbEG
	 UcFYaaVH0+Rm/vc4H9rRIJnUoA5+Lu0NuLN+xc3vQPf8QNg2rkyI1kI9uRTmV8OhASw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797411783;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=uLbrzhb22RRy0gdRwxodP6MZ6SUSGD95GOEwWrm6SFU=;
	b=Awo9wVY4XQuIeNbgBjemSXBrlhCs7vshzzGQ4NbqX/b9N2snHF9K6gAmdT9pmgUpS4CU
	 8zKdELmu/PwowJkKpgHlEPQPZ0C31rXlv7D5KLl3K6ip+BJnHGM4nr+iO7qBH02cmbb21
	 yBSqxSRs6sYg/2/NfQinEg8dpE5OBUuVHN2rRX/bN8Ct02f6ihgJJN1OJ3Poxc2N2B+If
	 EkPxzTr6+X/qzAn/5rzxlLjtNPlcFwdUHHQdTxhEIqGsGAiBg2MGa/v+4JRORTb9J5N21
	 uHNwLYEne+eyb4unbmusBjXVQ57RUpJw0TimY27WwnEXWDg69ZWLGB7A1silpRraL5A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797411783;
	bh=uLbrzhb22RRy0gdRwxodP6MZ6SUSGD95GOEwWrm6SFU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZMs9DO2XzoTwYD1XOOEqIx83W6yqf8/plqjirzlkNmwFkTEJ3/x3cfV4qPhm9LLIq
	 ABr1Pddu6MhGej/y9JIAbBursZAQb5yHy+9RwTupAUfkBV6t/eWxtNhBWzR8cGcz47
	 w0xfhIzzaqpjokc8R8Dl0we42CGsUYPHAsxlzhK/279OFGSU6pPDunYs+yqmrwMa4H
	 2RBOUKpoZLMzOiZFfY/RdC5qZ6TnfEIBBYt6xhQea9y+c5grpm6EsKoPuZ+z/he12o
	 P4Xcw/zN0wlGUV5Q23wU6HwNe4RmCc35OyPS+cExQzEvv8C9bLvtvWqdFZzSs8m+Ik
	 NcsdWRZAGIpIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3419540EC7;
	Wed, 16 Dec 2026 09:03:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id E1DB2364
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:03:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D3A0040677
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:03:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eKZWgJHZUoEd for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:03:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D89C44009B
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=linusw@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=GC1viv/2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D89C44009B
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:03:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C2C56618ED
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:02:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CDC11F01566
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797411778;
 bh=uLbrzhb22RRy0gdRwxodP6MZ6SUSGD95GOEwWrm6SFU=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc;
 b=GC1viv/2OSGbg81m48fIM70CjRTNrCTlekZHfkEMHDe5XglT+XcDznC8O47IzLfib
 iD05NsYqv+AgzQcbyIYvo7OhUmvoMvovnji+D1vhJOKrL6JgerSlv1amBTZa8Y9oop
 t+pxY1exEnWxrs8ewA+5kTqLUvvJ0h5I2e83iZrhBXuCg2B7fUr93JbCxqM2/1kYYy
 ZNZ0ZeZfyCY9gJQ2WsjVsa+/tNRjnqs3TiItd7XDKpUR3msMZet1GGKnOpgXue+bTi
 cueiVmhG798Rn/MHUDwmkrEaxAMb6V91HsciApxKNFZ8Az8Aj8QhSVdpqxidEopXTs
 aQY1YX/H4OQ9g==
Received: by mail-lf1-f47.google.com with SMTP id
 2adb3069b0e04-5c50f64df7fso1548825e87.3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 01:02:58 -0800 (PST)
X-Gm-Message-State: AB4q+uGCO4nySC+e65lssJfTymMtmyyWaFsM8TEXuIoQ3GuMmsogdnxA
 VSwmq1uyY8y9ZBUkxsvqdjdQ4ZY7nJmRzTn3ijtHoyqdB/452DsXm7W8+4sf3os5PNn3cEV21k5
 AdZe2DbFCj0oTL+4PEQZ7iTMSExoD4GI=
X-Received: by 2002:a05:6512:3d16:b0:5c3:2517:e864 with SMTP id
 2adb3069b0e04-5c54dd4ce82mr443386e87.53.1797411777322; Wed, 16 Dec 2026
 01:02:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-upstream_pinctrl_gpio_fixes-v1-0-6994e8ba4faa@foss.st.com>
 <20261210-upstream_pinctrl_gpio_fixes-v1-2-6994e8ba4faa@foss.st.com>
 <CAD++jLm3+SXuAvvw4ChpFcHO1FEw6vFxwqdF+e5=LnKDZerU_w@mail.gmail.com>
 <45c38ddd-583e-4636-b1a3-b8d620add77d@foss.st.com>
In-Reply-To: <45c38ddd-583e-4636-b1a3-b8d620add77d@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 10:02:43 +0100
X-Gmail-Original-Message-ID: <CAD++jLmTga67HE1h_50gjGxwSnvhto+8azvL06LHNrzH-kYULg@mail.gmail.com>
X-Gm-Features: Aa3M54rhfWFr0MxB-OuOJIwzpjj61ZTp0EJD7gzq6dV-KQ-dc2glwdeA7KCjF2E
Message-ID: <CAD++jLmTga67HE1h_50gjGxwSnvhto+8azvL06LHNrzH-kYULg@mail.gmail.com>
Subject: Re: [PATCH 2/3] pinctrl: stm32: Isolate IO sync code
To: Patrice CHOTARD <patrice.chotard@foss.st.com>
Cc: u-boot@lists.u-boot-project.org, uboot-stm32@st-md-mailman.stormreply.com, 
 Tom Rini <trini@konsulko.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
 Patrick Delaunay <patrick.delaunay@foss.st.com>,
 Antonio Borneo <antonio.borneo@foss.st.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Fabien Dessenne <fabien.dessenne@foss.st.com>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 3:20=E2=80=AFPM Patrice CHOTARD
<patrice.chotard@foss.st.com> wrote:

> So if you don't mind, i will keep it as it's, as these 2 patches will be =
reverted on U-Boot
> when U-Boot device tree will be synchronized with kernel v7.5 (with STM32=
 MCU's support removal)
> during U-Boot v2027.7 preparation.

OK then!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
