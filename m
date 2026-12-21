Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59603606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 02:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0D0utXNN;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=flaviutamas.com header.i=@flaviutamas.com header.a=rsa-sha256 header.s=purelymail3 header.b=nuHmDV9g;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=iZP6O+AW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 365E880C8E;
	Mon, 21 Dec 2026 02:54:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uw2GUmRV3BMR; Mon, 21 Dec 2026 02:54:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7C75080CAF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797821671;
	b=eYHbFPXE4rrlqHdf3tnjMcSS2bFc9JgAWghveCLQvkIR5g5CL2OqSqSfGTHZHrCTeyt2
	 Rgq0HJCAOngOl40gjA/kQJWa3FOI+RNnMLDewRzpEwUashQ6ciKmMzTRWFwlUz3lo37NB
	 X6l77r94H05DcFKK+Tmu2aH7MKerSyZHnYJzwpWiKMy3Zd4wQLI0qGWcesLoDz0l5fjhD
	 1Ryw12pMiEhwD8w8J2G4nqrhajccQksQLZgfIRZ7MLWjeMMHPtP+/o3wzlQcyr4wSJhST
	 DE7guaKEOjwWDCPjdDuSBVqA6m7Gb+WiFb41aixjXo+D0tmuPR/HrMH4/XVwanEauTQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797821671;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:
	 Received:X-Gm-Message-State:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=WQYOo6TAznO0j7xbxnzmcYDILXd5PIvActxxGnGKoSA=;
	b=e+mvT0mhD2UqaXBUZzygmwP1p+fTe9VqhbD/SuqZ+ob6B8CYy5cg6/BGUPV0aeHgnvEA
	 s/dvKJIrnNi86i4GgyrRhrwol4963N1VP7eYXKR/ndHQfFLQyeum8N+8iQXAG+bDWWfeQ
	 MyQwt8Y0QtNHHNnBLpX0WfQO+uVEdzVjHlfGdcGqp/7PNsdkX6lS/wOLscrRDNnx122in
	 +aSYM99IZUTiCB4U/P9Qs0Cx8bLgsR0rC1u/2Uv/lpr5KSeIk+j+/0RezOdA7W64keZX0
	 KQeDnWhh3DHkWHOEgeEsSjm/6uZKstq7bAvob+y1dstX8EUY1e1L+3NJxikt9SeTfog==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797821671;
	bh=WQYOo6TAznO0j7xbxnzmcYDILXd5PIvActxxGnGKoSA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0D0utXNNaMPmp8eu7Bg7e6KsKDzhseEWMbU04j59Ne0IxvvEj3m709T8pWT1PH2Fu
	 xTjKnilW83VMAPXEjP3k4EbxFeiwNQ+UemZ5bv149xCJLHrDNl7UqvBlODguy/eMy8
	 gP0ULwggeJ/jywlR6rHdZtDQaM3h4EFmS2ra5ABBSNTGsvyAY8M40wz2+7HueJbSUF
	 R+iNh7WYS1bUAavZDenMXnr8A1rObIZrBFrnLCSBtmH80Dk52y+qnZja1PDbh2AHXN
	 6nXTpWCj8tbgr9kobRcG3uxFcfYe+9wl0cRHPjLabTj7Rlpw5fe6I9ocwtPmO+dPfw
	 kFQC29qamD/XA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7C75080CAF;
	Mon, 21 Dec 2026 02:54:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 34A52F3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 01:23:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3237B60603
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 01:23:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QukbHdNvrvur for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 01:23:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 03629605B5
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=me@flaviutamas.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=flaviutamas.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=flaviutamas.com
 header.i=@flaviutamas.com header.a=rsa-sha256 header.s=purelymail3
 header.b=nuHmDV9g; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail3 header.b=iZP6O+AW
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 03629605B5
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 01:23:41 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=nuHmDV9gdYvncYllFw4o4MjzgEGLT5cpNG6h6P7vRosyW/PHjoPBCeFiTNQZfYB5l981BCe9x+8VFo6OxA47R2bkMHP8usWt8yfq7n0u/mV6Yv4fa5nCZ2NZpbeSds1/xqRsSOoSsogXF5Jnib2lp5i4stiHO+GzFW2/5A7JXthByMPYqDxWR+KVZvOfT5uSEq8LntZMDdfmgJr2pgLZrhdpeUOLfZSQ9VK5lOerEqoLEfsWQ3WQXtcIXFrj6x2KbXD/LDFL/+Z50piqFpxYrE5dZmHD8mE73k7vd6DIwAXh9zLuvFkVRPzrlVTUjYwwz3jN7uutGruSPOVqaiCQjg==;
 s=purelymail3; d=flaviutamas.com; v=1;
 bh=WQYOo6TAznO0j7xbxnzmcYDILXd5PIvActxxGnGKoSA=;
 h=Received:Received:From:Date:Message-ID:Subject:To; 
DKIM-Signature: a=rsa-sha256;
 b=iZP6O+AWyzfCTL6nSczDAmQhHkLsax5kLUXlPuIf8PPFTp6osZAZTIfzdMJgm3jfWehH3+OhfodbNKIpU4Fl25+Du0E6SHY9ClX6PFxGd6cbfm4Dw7qJMjSAMg+k3qRwnh21sWJYlGp6jSnl8L72ZqcSLjw95K6BE90YeZsWVlWF4MK5Jz8lDIEYTa604pgCH0HvKK8ufghmiqoYiWg2bdmt/eEvxXzMmCrEmp0fgFkDnzNzbiZFIjC7IncIB/Liph/W7FKB+5XRF29alwGBD4MczOPeYZzHCtEBSMHU4R/mL2GofWO+eQOYs6kebCl/FhPVy4dV9jtntWPH4INj2A==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=WQYOo6TAznO0j7xbxnzmcYDILXd5PIvActxxGnGKoSA=;
 h=Feedback-ID:Received:Received:From:Date:Message-ID:Subject:To; 
Feedback-ID: 10499:2367:null:purelymail
X-Pm-Original-To: u-boot@lists.u-boot-project.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1865452486
 for <u-boot@lists.u-boot-project.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 21 Dec 2026 01:23:39 +0000 (UTC)
Received: by mail-ot1-f48.google.com with SMTP id
 46e09a7af769-86646029333so207812a34.3
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 17:23:39 -0800 (PST)
X-Gm-Message-State: AB4q+uG0t6rncLTV7nzoVo/ApRbajeWBi2JHYzXGcvWnrj7UHCHH/qGY
 RrVPzIwXsYDW8z7NFmW4am8KBjyCCDK92GEMTAOy6IWSUVfaiCtEmIcZt392FRExsEIRwVIwOt+
 oyGY1mfS9NuSH4qqez38goVTuzd48SgE=
X-Received: by 2002:a05:6871:8785:b0:4b0:40f0:740c with SMTP id
 586e51a60fabf-512142f97b4mr9298449fac.0.1797816219503; Sun, 20 Dec 2026
 17:23:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220-b4-xhci-usb2-disable-v1-1-269887b5647f@flaviutamas.com>
 <aae5801c-bb19-4a7d-bf95-58a9cd362d46@mailbox.org>
In-Reply-To: <aae5801c-bb19-4a7d-bf95-58a9cd362d46@mailbox.org>
From: Flaviu Tamas <me@flaviutamas.com>
Date: Sun, 20 Dec 2026 20:23:03 -0500
X-Gmail-Original-Message-ID: <CAKCn7JGvWjf10VcRLea-fWpL=OcYEE=RvxTDd4J+Q3tQBL1RLw@mail.gmail.com>
X-Gm-Features: Aa3M54pu5pknVouoZatck7jop7YzcGIyTQ-zCDh-qfnKWlHX-Ci4IAwBQLcaPW4
Message-ID: <CAKCn7JGvWjf10VcRLea-fWpL=OcYEE=RvxTDd4J+Q3tQBL1RLw@mail.gmail.com>
Subject: Re: [PATCH] usb: xhci: Fix USB 2 root port disable
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: u-boot@lists.u-boot-project.org, Bin Meng <bmeng.cn@gmail.com>, 
 Tom Rini <trini@konsulko.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Mon, 21 Dec 2026 02:54:28 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

It's not ported from Linux, I just used the Linux code as a
reference on the correct behavior. It's been implemented correctly
on Linux for a long time.

On Sun, Dec 20, 2026 at 8:10=E2=80=AFPM Marek Vasut <marek.vasut@mailbox.or=
g> wrote:
>
> On 12/20/26 11:29 PM, Flaviu Tamas via B4 Relay wrote:
> > From: Flaviu Tamas <me@flaviutamas.com>
> >
> > When enumeration fails, usb_hub_port_connect_change() sends
> > CLEAR_FEATURE(PORT_ENABLE). The xHCI root hub reports success but
> > leaves the port enabled because it writes zero to PORTSC.PED, a
> > write-one-to-clear bit (XHCI_PORT_RW1CS in include/usb/xhci.h).
> >
> > Tested on a MacBook Pro M1 Pro (J314s) with a Raspberry Pi Pico
> > connected directly to a root port. The Pico firmware deliberately
> > stalls the configuration descriptor request. With Fedora U-Boot
> > 2026.07, GRUB read PORTSC as 0x603 (connected and enabled). With
> > only this patch applied, GRUB read 0x6e1 (connected and disabled).
> >
> > Write one to PED to disable a USB 2 port. A successful reset enables
> > the port. Reject SET_FEATURE(PORT_ENABLE) as unsupported instead of
> > writing one to PED and disabling the port.
> >
> > Leave SuperSpeed ports alone to preserve unplug detection. See
> > xhci_disable_port() and hub_port_disable() in Linux v6.12.
> Is this a fix ported from Linux ? If so, is there a matching Linux
> commit SHA ?
