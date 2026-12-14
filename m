Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5768606A68F
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 11:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Z8ZRG0hC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFgSXap/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 81A3060724;
	Mon, 14 Dec 2026 11:33:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hPulIvc508fG; Mon, 14 Dec 2026 11:33:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 625AE606F6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797248025;
	b=JP6sb5+v58VWEUcgUZNR96o9K1rF2JQwRwGo7dREtI/U95I2AbQZaPSHgfkqOG5XWAYT
	 6nFOJ+KHKgnaXZZzPJlv6Gd8zaWqCnTtpyQwZ6W/WoS5VIq9DU4f1AMwVq5l+lv8bSAY7
	 oBay4/jIDoE5SAfOoXtI0tR7ftMtQBpZlcTC86SxgT3KKL3fWODgnLBIm7DQuRyMphvth
	 ellSe6iF+3L1eunLAJl/0xjOSGYVfBNMZZNvl6g+FCQj2JOT+4xRJn22Xvb4Ugh59Vm86
	 q0DK4BoxTEveIopX1S/0W11mhYGTWpQaG3pdEW0xKtLhRs+2w/+36y5Fl/QX58VaQwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797248025;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=2XuhDk5xVyjExUi4oDXdqLTxs2ZStYgpc7LpMdfIJWs=;
	b=p5J9IHP3tGt7O1Vjv8UGDapBv5XIy36fYI+TY3dYt44CvTOg0EYn/vLLDM+Fd0cN/2ym
	 u8kVuqg58ANVn2BI5CsTlydTb7Ua9d0kJrhvbw3R0DO1L2jhpFcWD9CYwDrDKxUnGUFRT
	 vl0S7eMyfIdvmTh6dOQcQurS9zuHWiA11VFi0q3Hl7eLoCwQySBfrNRnQVIjlvgsVKedP
	 lDEPz/DLZP+QCpPBlf8eEUDs7pCXJRkf4aJ+himo0uZXf81Rq0tiPulSFey3EQSGa31ny
	 zgi1aBdFgR6mMPPGpPFMgV/zlESRym8V4cbAib9tn6pApjZBkAIANSn2wCqrCGI2d0Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797248025;
	bh=2XuhDk5xVyjExUi4oDXdqLTxs2ZStYgpc7LpMdfIJWs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Z8ZRG0hCisjmvXMsJFvtuobJNa/d8RpST+nkzluJ021r3NC3AG8nK+jg9c3miDPvn
	 rUT9Ofp663ePKjN8gzeLPrT2vEqji4IWSiK3mhR4JudegwCj9GxdrfJyl9h6k2sms0
	 bvQ2GNbmVilosNRIqpOIGglACgxU6PBfbOHff2bbBjxc/hbEjWmWNkB5Q5zNHHsO9R
	 oPMS1NhioQpDL5eZLkYyOXM6QiwG0wbwxPHxTxU4vLwVmcUSEnrM37+OGYJxeggxrN
	 HLhDmN0whstgoYzZYOOT7/wTDkY03zfV+bUVo/w0xXAxCFBF3UBf01suPvLhdkUx2M
	 on5gAijvXbrRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 625AE606F6;
	Mon, 14 Dec 2026 11:33:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2C1BB4AB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:33:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1DD3D40360
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:33:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7wxiXQUqhyuP for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 11:33:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E902640486
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::a2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::a2e; helo=mail-vk1-xa2e.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=IFgSXap/
Received: from mail-vk1-xa2e.google.com (mail-vk1-xa2e.google.com
 [IPv6:2607:f8b0:4864:20::a2e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E902640486
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:33:42 +0000 (UTC)
Received: by mail-vk1-xa2e.google.com with SMTP id
 71dfb90a1353d-5f026820b37so970232e0c.1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797248021; x=1797852821;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2XuhDk5xVyjExUi4oDXdqLTxs2ZStYgpc7LpMdfIJWs=;
 b=IFgSXap/nrQ0LIaC7kMuB3jiYITvYTNo1qN6qDjHS1krg7usWZCO5VbagGgYViqh66
 1TPoZpFm1i4joU70nW880B5HfJjL6Dy0Md7XdD1XM4t0zZYopTkeOrQYx9po0W/bijvi
 c4NSuekT0OR5AuJnOGA5HSGvrgozA63H0/tKy1XOfZagrpMqrVZ1zGe/PIrZzGnhyjg/
 9N7TGwviEYgfxk0vPtILu12eFWEHeDnyNVlAc+/K27tri6aNbkSqOs7z/oBYldSvQRJV
 LMiKRshYrxrEbMTF9hzLs8eMQUvo/xMmo6zAZM0kDri5E4K5znJbwGAoeIu+dhFxX2el
 vyxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797248021; x=1797852821;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2XuhDk5xVyjExUi4oDXdqLTxs2ZStYgpc7LpMdfIJWs=;
 b=srirXHN2XJ1EyAkbbQQWO3MRxSJ4yjBFlGdMJ6f62QKoXIgAnjovlKjZX/un/UpJ15
 4V4ThKxdHRab5oJ4rKkc4UHBGmTTQWta1K9/owVHvLqtFoAjrY+W4hNQ5vsst4kstyHj
 YETZgdqszvtfFD2BcPOik2whGpq2EGgiS8g66e8L15W46k9oFSO+ZAzLzXLmLq5UuCvC
 4q3jw+7ObiYgKFxU4g/+nQMhN8jwSxQtXYMD3GzHIB0K5Kv1dt5Zq5Piu9MoFcq0GfJt
 g9Tc+2BheeomslBo+Hw6SuX+wK8iHCck+wwfBZfsiHq3FbkBgIOtNKIvDqixK2eTJxZq
 dgjQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFHwrumNqS5+1zUAyyMX19ONb8+ZWBmJnNcLUdJHnd+IHS+EaOn+zq90rXj9xY8qwvfttumUko=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGhjkL1eIg6CeXgwhRyxhxFfwLwSGCieq04SIOle2ph5hDiBHJU
 qus27cXa/vQ2gMyUiW3ZOoxwJcjXbeBBO0/kqz5CoIJtwFeJ83tfvdu+eMteCNUpnAHEp6YJipN
 XuVk4WtVO9+GU03vs7M/7JR3mY3YrEb0=
X-Gm-Gg: AZFdTZeqhQ2H5IsmnwvtwWuqhuqvNauPUONb/qTFW9d7vQxVtkfCt95MmG+0NkMbIG4
 xoWl2Gl3knfa9dfsOmoEwHbrbNZpes4MUXMuPqr2gWdisP46YQCBiorfP4hpCIHp4+oQeqPpkus
 G+KFSznNiVFydqvc4b+XHio1q6wBS9Uwmk0Gh4K3sYLwywnIFmHdFn7f5rvcgPFO+50zGrg/Mbs
 Sg/svQ/Ba/SE3q/uoW60KUiR+T8BUjQpXR9YXUgvV734tKvDE1SLsvRGXsPKig0n1FQxQVsubqI
 zVdeY/j8Twtx5/M7aqCGsqoxTHpXiPRjwoakQoGONHznonPA+o7/jE+3881o5q9P4kbwsF8xyjf
 wD2sMAr8lTr2TV0s2SEk4cOMQk+X5XM+91arHpYsGfDbGywkC2EFfwK3fOsunvcIRhnbmhBhCFK
 K3gJ8RqeBG7NH1KzTicqGrKaH8YQ444qWANgqhyFl9KuUd3fGquM/9FujSLevRAQsFfB8yqpXOJ
 bRNa3w9qj3f1elEJ/ZIBR3RQ9J3pz12+cBq59SJ67nzBN4XI+i9
X-Received: by 2002:a05:6122:c81:b0:5f0:4f22:b3db with SMTP id
 71dfb90a1353d-5f17ea2b52cmr3278039e0c.3.1797248020065; Mon, 14 Dec 2026
 03:33:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-submit-lwip-fastboot-v1-v4-0-32df5fe57584@gmail.com>
 <xhkdbfqw4ndgu.fsf@mkorpers-koolstof.csb>
 <CADvTj4qDLK+p_jNu_CqKokTf_nq7Q5kBTKM=OhC-ZeDvWVr5rQ@mail.gmail.com>
 <xhkdbcxr4np7v.fsf@mkorpers-koolstof.csb>
In-Reply-To: <xhkdbcxr4np7v.fsf@mkorpers-koolstof.csb>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 04:33:29 -0700
X-Gm-Features: Aa3M54p08GbqaKP952ROZ_cvo1oDCWvuOHBELJxIb_pQ1e0HZJSwloYCahri52c
Message-ID: <CADvTj4qG7bYBtUKxMAFGQfBP5PLum3Ko61X=3Ok2=Fw+P0S7yQ@mail.gmail.com>
Subject: Re: [PATCH v4 00/11] net: lwip: serve Fastboot over UDP and TCP
To: Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: Jerome Forissier <jerome.forissier@arm.com>,
 u-boot@lists.u-boot-project.org, 
 Guillaume La Roque <glaroque@baylibre.com>, Tom Rini <trini@konsulko.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Kuan-Wei Chiu <visitorckw@gmail.com>, 
 Simon Glass <sjg@chromium.org>, Vitor Sato Eschholz <vsatoes@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, Petr Hodina <petr.hodina@protonmail.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>,
 Mingtian Li <limingtian@email.szu.edu.cn>, 
 Mateusz Furdyna <mateusz.furdyna@nokia.com>,
 Casey Connolly <casey.connolly@linaro.org>, 
 Sam Day <me@samcday.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>, 
 Alessandro Rubini <rubini@gnudd.com>, Julien Masson <jmasson@baylibre.com>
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 3:14=E2=80=AFAM Mattijs Korpershoek
<mkorpershoek@kernel.org> wrote:
>
> Hi James,
>
> On Fri, Dec 11, 2026 at 09:15, James Hilliard <james.hilliard1@gmail.com>=
 wrote:
>
> > On Fri, Dec 11, 2026 at 6:39=E2=80=AFAM Mattijs Korpershoek
> > <mkorpershoek@kernel.org> wrote:
> >>
> >> Hi James,
> >>
> >> Thank you for the series,
> >>
> >> On Mon, Dec 07, 2026 at 11:14, James Hilliard <james.hilliard1@gmail.c=
om> wrote:
> >>
> >> > Allow hosts to use Fastboot over Ethernet on U-Boot builds that use
> >> > lwIP. The UDP server shares the legacy protocol handler so both stac=
ks
> >> > negotiate a session and give the host one response per sequenced req=
uest.
> >> > The TCP server handles length-prefixed frames across segment boundar=
ies.
> >> >
> >> > Tested-by: Guillaume La Roque <glaroque@baylibre.com>
> >> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> >>
> >> On the 5 versions that have been send, I see that you've not responded
> >> on review comments.
> >
> > I've responded directly to review questions in this series, for example=
:
> > https://lore.kernel.org/all/CADvTj4qwcCq1WENEy28BLdDQmADPCL3KG9Q=3D1o93=
YcenebnHZg@mail.gmail.com/
> >
> >> Please consider replying to review emails to explain your rationale fo=
r
> >> these changes, rather than just sending another version without
> >> replying.
> >
> > Oh, I assumed respinning with a review directly addressed is
> > effectively a reply. For those cases should I reply with a link to
> > the respin addressing the review as well? I assumed that was
> > generally redundant in most cases(i.e. since I note the change in
> > the changelog) although I usually reply directly as well for cases
> > where my respin deviates from a reviewer request or where I need
> > to clarify something.
> >
> > I've been contributing to Linux related projects for around 10 years
> > and nobody has mentioned this as an issue previously from what
> > I recall:
> > https://lore.kernel.org/all/?q=3Djames.hilliard1@gmail.com
>
> It's probably up to personal preference. In a world where most
> maintainers are struggling to keep up with LLM-generated patches,
> I personally appreciate getting replies from a human.

I've generally just tried to keep my postings minimal to not
spam mailing lists and avoid wasting maintainers time.

> Working on community projects is difficult these days :(

Yeah, I get it, big eternal september sort of situation and all.

>
> On that topic, can you please confirm this series is not LLM-generated ?

If you're asking if this series is raw unreviewed LLM output the
answer is no.

Is there an issue with this series? I've had plenty of similar
lwip related series merged recently and those were fine right?

> U-Boot does not have an official document about AI usage but Tom's
> stance has been "please don't". See:

I assume that just means don't post slop in practice?

It's not very clear what that means in practice since most u-boot
drivers will have kernel variants as well and those aren't likely to
be getting merged into the kernel without going through a bunch
of LLM reviews. So the u-boot side port will at a minimum have
typically been ported from LLM reviewed kernel code AFAIU.

>
> https://lore.kernel.org/all/20261207180533.GK3176972@bill-the-cat/
> https://lore.kernel.org/all/20261116211731.GL554944@bill-the-cat/
> https://lore.kernel.org/all/20261109172917.GQ3741582@bill-the-cat/
>
> >
> >> This is documented here:
> >> https://www.kernel.org/doc/html/latest/process/submitting-patches.html=
#respond-to-review-comments
> >>
> >> Which is linked in the U-Boot doc here:
> >> https://docs.u-boot-project.org/en/latest/develop/process.html#review-=
process-git-tags
> >>
> >>
> >> Without replies, it may look suspiciously as AI usage, which is "pleas=
e
> >> don't" in U-Boot for now.
> >> See: https://lore.kernel.org/all/20261207180533.GK3176972@bill-the-cat=
/
> >>
> >> Thanks
> >> Mattijs
