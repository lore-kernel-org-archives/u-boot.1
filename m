Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97142606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 18:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EifwQ+vF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZFauYNa
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3C0B040596;
	Mon, 28 Dec 2026 18:25:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CE3TNJqTO6bF; Mon, 28 Dec 2026 18:25:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4EA1A40501
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798482304;
	b=Xu//MJ45KWv7SO5xvTQKu4U0D8Q7aAnzBmPSIyj4n8kmEhDLZZpB1NLCpad4gJYqpLDn
	 o1Zye3TWikOkzgCz0WE+geJCHA4RREt318MDnacX0Cr5ZpqY+FuMvE27OSHI7EMNu81Bs
	 RTzL5xW/k9UDHLQMS4X/0Svjq2+N5oFT+q3713Vyyhg7SkTsbpnfMjFf4TyUCnT2aUroJ
	 5xphMwyj3j+vQ/vYxEEkzDvdbR1zIynpmqyPwApK7BHfDphZ5me02IUgIzKx+njBumIMg
	 1jSVOMt87o7T2o+GGTBS43jW9mC1z/U+oDjhIvbJ/ryBAqN0nR52JfNmHJmZ+kOM8Qg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798482304;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Jn3QaqIaV+8AATe1A9FWe0t9t3IKi+ag03PfjvfWDSk=;
	b=N2bX/gWsNlj9ld8FVsCTq9FlDzhlXj00MCERa8zmBhnFxITKsMwIk2ljGoUOfAkKjGDw
	 i3ENx9U7JqitkPYc3Ff4Nv/HHFsu2KmxuTSicgDW/uwRzWLHye9qoPNf2mSZo0tyKqiTr
	 rJZx3apBz/TI3WgRMVliJgvkU4TDRqSucn26zwYpdnWpVLrYYIWtql6RDgmIWfc+b4t9s
	 n1J9z3iP23b2gKMZIoQM+YKKxSMC6X5VKla7YqNue31m4YcNrxyA3t881ulv8WqS3Jo0u
	 oJ9LydpnfTCGeYgrw8TJ2dqB66MqKH9n5t2mMJkx5qTP2Q0eAIo59kWLFSt8+EMVN2w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798482304;
	bh=Jn3QaqIaV+8AATe1A9FWe0t9t3IKi+ag03PfjvfWDSk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EifwQ+vFY5LOABburXwviR4HluoMds94kVgRSuWn+W2LC+LI/xeqlEtL50r3qbHZC
	 f4h5EbxaLO0T1WsqNYFb8pWZIb24vXkDgxGGPmQwt3OJWRXtS5rKeiT8OsxnEOfvYy
	 30rwf7CiRcSDr2m88UOZFRaEW8pk/Op+VSX1utwvhMi1H1DdmX6pMRWeX15rl9LnoR
	 D1y5FJFUzpB/RqE8BgyB6b1RqeQAQ2VBPowp/+nU63U/vp3hJTXbBWaj4tXG039ijY
	 fyfmqPucBtMTnP2eY0kqrK7IcGTfOqbhl1Ly0eSSYPcnWj5iSY4F8LjcIWY80qevKD
	 I9gXXrYrY1QdA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4EA1A40501;
	Mon, 28 Dec 2026 18:25:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 325C496F
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:25:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2331680B11
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:25:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1VCA6LIKvUw2 for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 18:25:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0621480B0F
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::136"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::136; helo=mail-lf1-x136.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=CZFauYNa
Received: from mail-lf1-x136.google.com (mail-lf1-x136.google.com
 [IPv6:2a00:1450:4864:20::136])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0621480B0F
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:25:01 +0000 (UTC)
Received: by mail-lf1-x136.google.com with SMTP id
 2adb3069b0e04-5c5aa85545eso3709249e87.3
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 10:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798482299; x=1799087099;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Jn3QaqIaV+8AATe1A9FWe0t9t3IKi+ag03PfjvfWDSk=;
 b=CZFauYNazeU/w1xqFASxi7ZagMdlmb7oFlf3wHacm8uqoxHl7QI7ly8t5W3ER/7Rnv
 AicIxwPVuGFF2ak/Ex+Yr7rPY3j7Tl/Fqt/KGdO6WbOJY41zQF9Q0WmmOF1+pP36ivq3
 doe05/dRTTMbjgE0hbuSwuXIsA5vCFUFlXMLUQe3glxwTclzJCLMwc4zU8vwbaVxaTVF
 gAI9rdgwnzZMpCL7wOcmqIhBzpGPI5EBi2P3kiGuZ/w4R7i5JSSLZhMnxweYgjtiiGMi
 +fJXqip+75Sgredcs4tqZZFxwyP3EXJ7Wczeh2RHUavgeJ7BkkIUDArlWS0zAgLD6rGF
 G1ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798482299; x=1799087099;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Jn3QaqIaV+8AATe1A9FWe0t9t3IKi+ag03PfjvfWDSk=;
 b=OdWjanMcwEu2IN/WELoBWG+iLdh1JHRWqYc5uZwVHHDLi1YcGwvYlFK6eEz/nP0/vt
 MybInZJ/gSrka2NZJ7iDQHZKzfJVni2PrrqO6/hrM3yAaLH/p6A36l5YGnTmouMde8la
 acupi0N2y+gOpBc5NwhR1Ip0MhN/cIep8AODuWYdI1ZSyxAA4hw2Q5BbOQACC/GEPgHa
 UL0xR3e6ec/+Ttokid0D8DBzbYBpZ+CZu+/G3RoRNHg1mcaHwb5MHhh8Zg2FWZUnq0cw
 PByl1KQPP1Q7T3mvcNjqRxZKyVEOXTk/fOVPBo6tfFSnBqD0IZD8/kseQi8yBECtI6ZV
 /tiQ==
X-Gm-Message-State: AB4q+uHl/uPYgM5lm7J/4Oe6q8xxtJbeToWwyDjb7bXpV8SHQB19325V
 UZpaWdbTRAnDHvdq8HCac8ezTn9fFusET8ntpA2ARf7DWZQEWgzwkEr4lASC+iZFROpTI5ZKAn/
 as1mWI9YNK5e1JFbhWnbKIV+sEni/qDY=
X-Gm-Gg: AZFdTZf1gpAomVFmfpG97mI6SF40sWSCd2kT5Z58XEVRgRDyvXtbz4gupyaK7TJtJuE
 yXq18xQQTFF0YYZR7f7IxyVyKG+QKZdA9/YOVM9AvBbPfk26gUcCvTfqrIyhGocwzpo1JRobpXQ
 Q/aNwM1Mw3dr3e8TN8QFnkfvQVh9YgpZQMCHMl2pFnLyJtT3jpS+J3ZbbZ4t0whDgATEN4gnOd9
 sGAA1oAlaHD1dbEobgAxCkuPoq0MdwIkapdpz7ASdgQXppTbOWeBZ40XrHE7EcBlavzLv0Jkxm0
 JleumNupIeAas9KGicRX5P1YIV+AaqfsVjlNe+gX84bB6n+xfiX7qfyDXemXzA5sxIDXFR/kfnu
 hcD2uIsRgim2QK168L2kxOwoMzF3IgntH6tgnbuCG0VwPhHd8rGOvXUu+m9EyLuNnMTaWfaGGJO
 eLbiG7BkTN6slKg9iveo9uQ58pASV94v9r8BlknjXGFiBvPQ==
X-Received: by 2002:a05:6512:b1d:b0:5c1:4a64:ca27 with SMTP id
 2adb3069b0e04-5c5a3ae5691mr5822652e87.6.1798482299331; Mon, 28 Dec 2026
 10:24:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
 <20261207165350.1402014-4-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261207165350.1402014-4-dario.binacchi@amarulasolutions.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 28 Dec 2026 15:24:47 -0300
X-Gm-Features: Aa3M54rsQ4AjecElCaHk32XhisyKw_aEWdxgQYcL1JoPhMY6LCC_D9tjOx7Fr-E
Message-ID: <CAOMZO5C=BD7nRC-DT5=snqaeQMpimLL6NNe-a-k9ZwK8LvNLvQ@mail.gmail.com>
Subject: Re: [PATCH v4 3/6] clk: implement CLK_OPS_PARENT_ENABLE and
 CLK_SET_RATE_UNGATE
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: u-boot@lists.u-boot-project.org, Peng Fan <peng.fan@nxp.com>, 
 michael@amarulasolutions.com, simon.holesch@bshg.com, 
 linux-amarula@amarulasolutions.com, Lukasz Majewski <lukma@nabladev.com>, 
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 1:53=E2=80=AFPM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:
>
> From: Michael Trimarchi <michael@amarulasolutions.com>
>
> In Linux, CLK_OPS_PARENT_ENABLE marks the clocks whose parents must be
> running while they are reparented or their rate is changed, such as the
> i.MX8M composite clocks, and CLK_SET_RATE_UNGATE the clocks which must
> be enabled while their rate is changed.
>
> Support both flags in clk_set_rate() and clk_set_parent(), reading them
> from the private clock like the other CCF flags.
>
> Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> ---
>
> (no changes since v2)
>
> Changes in v2:
> - Rebase on top of the parent enabling now done by clk_set_parent()
> - Read the flags from the private clock
> - Add CLK_SET_RATE_UNGATE support
> - Treat an error pointer returned by clk_get_parent() as no parent
> - Reword subject and commit message
>
>  drivers/clk/clk-uclass.c | 49 +++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 48 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/clk/clk-uclass.c b/drivers/clk/clk-uclass.c
> index c503f6733907..4f7830a5c9c8 100644
> --- a/drivers/clk/clk-uclass.c
> +++ b/drivers/clk/clk-uclass.c
> @@ -598,7 +598,9 @@ static void clk_clean_rate_cache(struct clk *clk)
>  ulong clk_set_rate(struct clk *clk, ulong rate)
>  {
>         const struct clk_ops *ops;
> +       struct clk *pclk =3D NULL;
>         struct clk *clkp;
> +       ulong ret;
>
>         debug("%s(clk=3D%p, rate=3D%lu)\n", __func__, clk, rate);
>         if (!clk_valid(clk))
> @@ -625,13 +627,42 @@ ulong clk_set_rate(struct clk *clk, ulong rate)
>         /* Clean up cached rates for us and all child clocks */
>         clk_clean_rate_cache(clkp);
>
> -       return ops->set_rate(clk, rate);
> +       if (clkp->flags & CLK_SET_RATE_UNGATE) {
> +               ret =3D clk_enable(clk);
> +               if (ret)
> +                       return ret;
> +       }
> +
> +       if (clkp->flags & CLK_OPS_PARENT_ENABLE) {
> +               pclk =3D clk_get_parent(clk);
> +               if (IS_ERR(pclk))
> +                       pclk =3D NULL;
> +
> +               if (pclk) {
> +                       ret =3D clk_enable(pclk);
> +                       if (ret)
> +                               goto out;
> +               }
> +       }
> +
> +       ret =3D ops->set_rate(clk, rate);
> +
> +       if (pclk)
> +               clk_disable(pclk);
> +
> +out:
> +       if (clkp->flags & CLK_SET_RATE_UNGATE)
> +               clk_disable(clk);
> +
> +       return ret;
>  }
>
>  int clk_set_parent(struct clk *clk, struct clk *parent)
>  {
>         const struct clk_ops *ops;
>         struct clk *old_parent =3D NULL;
> +       struct clk *clkp;
> +       bool parents_enable;
>         int ret;
>
>         debug("%s(clk=3D%p, parent=3D%p)\n", __func__, clk, parent);
> @@ -642,6 +673,9 @@ int clk_set_parent(struct clk *clk, struct clk *paren=
t)
>         if (!ops->set_parent)
>                 return -ENOSYS;
>
> +       clk_get_priv(clk, &clkp);
> +       parents_enable =3D clkp->flags & CLK_OPS_PARENT_ENABLE;

Is this safe for non-CCF clock providers?

It would also be nice to have sandbox tests for
CLK_OPS_PARENT_ENABLE and CLK_SET_RATE_UNGATE, including the
error paths.


> +
>         if (CONFIG_IS_ENABLED(CLK_CCF)) {
>                 old_parent =3D clk_get_parent(clk);
>                 if (IS_ERR(old_parent))
> @@ -656,10 +690,23 @@ int clk_set_parent(struct clk *clk, struct clk *par=
ent)
>                 }
>         }
>
> +       /* Both the old and the new parent must be running while switchin=
g */
> +       if (parents_enable) {
> +               if (old_parent)
> +                       clk_enable(old_parent);
> +               clk_enable(parent);

The return values from clk_enable() need to be checked here.

If enabling either parent fails, we should not proceed with
reparenting. Also, the cleanup path may end up disabling a clock
for which we did not successfully acquire a reference.

This is similar to the reference counting issue addressed in the
previous patch.
