Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847C8606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 21:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=T1Dk5f7P;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tg9vBIT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 49D4B50246;
	Wed,  2 Dec 2026 21:10:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CXki-RqY21E8; Wed,  2 Dec 2026 21:10:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8EBEB501E6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796245833;
	b=b7OzDiVJOk6p4ptmT9g9tYSm8dalLlAa3Y0JJC4CR1TD2aMcNlu2VEV0THOIeXybE5X5
	 PbJr7qbY4vxhZfV4X7TI/sshJz2+fpCmwtozlALCqMLksprZ6tKBVlFKWpgA8pvIGB7p/
	 4Yvn6Hci6e3YrD0IYXktRjfbZkvHNPZJWbH4wF+bulGpyNUo550lV9jj9G+AV60PuyV9I
	 6RkW/RQ2cAHTTt236to2hpw9oHVA/RfI9J4l5vcu2WZz4JE8B6ivchf2mUK1QEpMVmI12
	 mn6e+/2KVRAY2IsFiG1rix93JpB6kTnlWGxvkaGb5cd5ab7G6josfW3c1B/Up0A4xWA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796245833;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=HbmUmDrVm79YK/EJtreOV2gi2OjEuOfiCt6zG7++o34=;
	b=mFQyKJjJMsbbWwZ7003Xi9EflnDoDKqg30pxEJR4r8wie+/QcCHRhlSigOSiOx7WyiZQ
	 O7qCHyfZUrhI5R4Mi3l4KAxIF6zf3ueOkIOcMXPwAsnpNzqdC5uDZbW+Z02pD5d+wkce8
	 JpNN1ToAvf1QqUXX5rUA6JQ7QevLRq1v8hLdNkbGJXHfu1JCL6BjOl51RzyY4AeikxbqP
	 pHXYgtIdM3mN/SJosrOIip+GVed3Z8o14/vnfFb/KQXXxKrckwcAwEil8gPhbN5/tOHan
	 3gPryREa75WKLgQJ1ZN3w7FFAvOTCT7wZJH+HkdHZ4hpqgSoWaBx+UgnChM6D/m6g4g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796245833;
	bh=HbmUmDrVm79YK/EJtreOV2gi2OjEuOfiCt6zG7++o34=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=T1Dk5f7Peb171bPYZco8yIi/DV1qxb7YZ38ga3y54wHQcyE/IzZ+DKoCPW+cVMjyN
	 UbPOZx0hZlppoLzCXsO5qvIUfwtxZELnqUSmOx7fxnL/LE6IXiDmujyWQo/u0U3vwO
	 W6ZxYBHGGxpltS08s7uhImalP07X0HPFWN46QCbAS2SxuqN+bN4odBhYHgwToqmIO6
	 9682NeLJgssEexJpBacy/N8oYWbUKD6yvidFcQrJzOjnJlzxLMuWOXaDnyJ91CmyiR
	 ATPJiSWUpcT7aktlGnH5ZECeMl8vPEXWgsTSoIKidzLLGyP1DsKXVaQoiBraBE0+Pi
	 kWCfO3o8zP3fg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8EBEB501E6;
	Wed,  2 Dec 2026 21:10:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7DEC333E
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 21:10:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7B5426F937
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 21:10:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vlksRtg2ahhv for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 21:10:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B2DC96F60B
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::f34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f34; helo=mail-qv1-xf34.google.com;
 envelope-from=pbrobinson@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=0tg9vBIT
Received: from mail-qv1-xf34.google.com (mail-qv1-xf34.google.com
 [IPv6:2607:f8b0:4864:20::f34])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B2DC96F60B
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 21:10:29 +0000 (UTC)
Received: by mail-qv1-xf34.google.com with SMTP id
 6a1803df08f44-91ebf4cd218so118920276d6.3
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 13:10:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796245828; x=1796850628;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=HbmUmDrVm79YK/EJtreOV2gi2OjEuOfiCt6zG7++o34=;
 b=0tg9vBIT43XFb6i/BHqRlqqC4rUM+yhO1V6A4wODOyTcmUqUjP+umGHkP1nngGFScS
 EK7tFTJAc9wBIZar14heX2jufKctm+btjha3LpfjVTlzuC+vvIbum/QLDTdlZep0OV3S
 5MG7/3Z2MGMmQ+SHENzR+yV+h8Ag5QOtyRcrOFvymDa0o9l3sPObMFQ5ELRL0DCR1jSK
 8UyCuz1wXSs5eKKxoSSQpHF2Ds9GZ2ZGWXf4EfTn7zWb/G3tn8TJsm/q7mGoZSZizSks
 pJ5Q0lLRbeEI/3kyXJ0/WEAw7mKRTaO4tmL326OIgIJZ0r4SyQZxzuKVyf5WdKtEgyxg
 Ky6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796245828; x=1796850628;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=HbmUmDrVm79YK/EJtreOV2gi2OjEuOfiCt6zG7++o34=;
 b=szxS19/RjTtuhvK1oiKlW1NGD9csZOP/oMh6yDkNwADQ+098d+Bcf6qnB9oyqvzN2J
 8P5IOg14KSon33i8NAEf5ayN6UCAp4V0ByPZbfpko0HdQll5Vh3pBtU3W9v2aJdJxxEF
 UsKtmdRLZm+W/3Jt84L/Kl/G78goBlSd/xRx255d0d4pdhXZUjG249go17OB7LdkGv90
 vADKb+vvRcRdCeiEZWjTW1Z11XHT6BAGgt+HRJBC9Wn4YKfIIiPTimw2EYH5r0vXsI4i
 3o8L2lyCUxM7FWLHTdhzUKZGB7TVjJ68FkZhmac9MOPPFyfOy3wVZar3ezkiIslDfUVh
 8P1Q==
X-Gm-Message-State: APuU4Z8PSzbmFyjO+f+BoCQSA7VjQOMWJDwo7S2DCrIEo8JMZ6Na7JTS
 UU0oRFtECkrG97k0rbr36IwxqE+7WCMXZ88u6qy+/KvcO9dHdnNJqBRBXx+rrAIOYQGdV1+QjK/
 BWcDZgVOrm/OwBwz7ykn080Hmv396ATM=
X-Gm-Gg: AZFdTZeIMwEW6QHWhShzdp5LzZVFIRE8JLz6Ee2rZzKO218nQBuSJVCfE1cfTff0J0P
 nRGf+1FZSRR1pUjXL+LRCYKW4t++CVyh/eCA98MZ7Q3IJjVmUWDL+4tcMpIdpE4TmFQmkjEUM31
 UJxdjq9qWrmRX7tadoPxseutMeu8TyY0GHsXmkhKizwWgYZlJatnIwHsq9b760modb7Vcx5bgNh
 6wGfoBQbzcLSUWewlfJRb+VQcjdvH3mzaY3JUsQ0S0KD7A+XO/dbHlT2MHcPxfuM8spakOL8Sx4
 dEAg1KJ+Itdo1ZEr6pYwneVl9ZEQsAx2WJib1vTsqFPTao7kXivAAPFSCrDA5UUZXLn9xodywsb
 X6YubjLQrKtDGgI0mwMzPf7myBBQqaEB1ZFKGUY4Ef3WrB9Y30A01IwS8JcgGIZcPYTRhcPPtMR
 Bl/5MmAFKOSsrch60TUHgVoMdhHBTbvN8I4HnSkhuf7b8rMSMie0C51vEWUYytKsmc9xQmJMxbJ
 dIfoQ==
X-Received: by 2002:ad4:5c43:0:b0:921:2dc1:bb65 with SMTP id
 6a1803df08f44-92134ace2bfmr793462446d6.35.1796245827760; Wed, 02 Dec 2026
 13:10:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261121170127.942522-1-marek.vasut+renesas@mailbox.org>
 <20261121170127.942522-3-marek.vasut+renesas@mailbox.org>
In-Reply-To: <20261121170127.942522-3-marek.vasut+renesas@mailbox.org>
From: Peter Robinson <pbrobinson@gmail.com>
Date: Wed, 2 Dec 2026 21:10:15 +0000
X-Gm-Features: Aa3M54q14sIstYfrcTH4JBeNTAtq2KiLk9ZMyU5CnPNyLczTTshuDksmIkvaJeA
Message-ID: <CALeDE9NtLujYoZr+L8Rg+nN=cP+3MgxrtBc9LGGAY6cqrK_NjA@mail.gmail.com>
Subject: Re: [PATCH 3/3] net: nfs: Introduce NFSv3 over TCP with LwIP
To: Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: u-boot@lists.u-boot-project.org, 
 Andrew Goodbody <andrew.goodbody@linaro.org>,
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Tom Rini <trini@konsulko.com>
Content-Type: multipart/alternative; boundary="0000000000007e3a480661ad127b"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000007e3a480661ad127b
Content-Type: text/plain; charset="UTF-8"

On Sat, 21 Nov 2026 at 17:01, Marek Vasut <marek.vasut+renesas@mailbox.org>
wrote:

> Add support for NFS over TCP in addition to NFS over UDP which is
>

Dare I ask the question if it makes sense just to consider going straight
to NFSv4, I think some distros are even removing v3 support these days.


> long being disabled on most distributions. Introduce "nfsservertcp"
> environment variable which must be set to 1 to select NFS over TCP
> instead of NFS over UDP to avoid breaking existing users.
>

Isn't there a way to test to see if one works and falls back to the other
variant, like a port check or something? It feels like this should be
automatic.


> The implementation adds parallel set of functions for handling the
> TCP streams that are established with the server -- portmap at port
> 111, NFS and data connection as determined from the portmap. Unlike
> the UDP, each TCP stream has its own struct nfs_conn_ctx associated
> with it to track its state.
>

Portmap goes away with NFSv4 so that might be simplier?


> The UDP functions are retained with minimum changes. Due to the
> nature of the two protocols, it is not easily possible to merge the
> two sets of functions into a common one, although where viable, the
> common code is factored out. The TCP variant of the send and receive
> handlers adds and removes a fragment header respectively.
>
> The network handling loop in nfs_loop() is slightly adjusted to
> cater for the TCP, which has to perform nfs_send() in this loop
> once a response was received, else the NFS state machine falls
> apart. The UDP does nfs_send() in its .recv callback instead and
> only invokes nfs_send() in nfs_loop() once to get the state machine
> going the first time.
>
> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> ---
> Cc: Andrew Goodbody <andrew.goodbody@linaro.org>
> Cc: James Hilliard <james.hilliard1@gmail.com>
> Cc: Jerome Forissier <jerome.forissier@arm.com>
> Cc: Shahriyar Jalayeri <shahriyar@byteray.co.uk>
> Cc: Tom Rini <trini@konsulko.com>
> Cc: u-boot@lists.u-boot-project.org
> ---
>  net/lwip/nfs.c   | 218 +++++++++++++++++++++++++++++++++++++++++++----
>  net/nfs-common.c |   3 +-
>  2 files changed, 205 insertions(+), 16 deletions(-)
>
> diff --git a/net/lwip/nfs.c b/net/lwip/nfs.c
> index b435403169a..7756c7852ec 100644
> --- a/net/lwip/nfs.c
> +++ b/net/lwip/nfs.c
> @@ -10,22 +10,100 @@
>  #include <time.h>
>  #include <dm/device.h>
>  #include <linux/kconfig.h>
> +#include <lwip/altcp.h>
> +#include <lwip/priv/tcp_priv.h>
>  #include <lwip/timeouts.h>
>  #include <lwip/udp.h>
>  #include "../nfs-common.h"
>
>  static ulong timer_start;
>
> +struct rpc_frag_t {
> +       u32             frag;
> +       struct rpc_t    pkt;
> +};
> +
> +struct nfs_conn_ctx {
> +       struct altcp_pcb        *pcb;
> +       struct pbuf             *pb;
> +       bool                    connected;
> +};
> +
>  static struct nfs_ctx {
> -       ip_addr_t nfs_server;
> -       struct udp_pcb *pcb;
> +       struct nfs_conn_ctx     conn_rpc;
> +       struct nfs_conn_ctx     conn_nfs;
> +       struct nfs_conn_ctx     conn_dat;
> +       struct udp_pcb          *udp_pcb;
> +       ip_addr_t               nfs_server;
> +       bool                    send_ok;
> +       bool                    transport_tcp;
>  } sess_ctx;
>
>
>  /**************************************************************************
>   * RPC_LOOKUP - Lookup RPC Port numbers
>
> **************************************************************************
>   */
> -void rpc_req(int rpc_prog, int rpc_proc, uint32_t *data, int datalen)
> +static err_t nfs_tcp_connected(void *arg, struct altcp_pcb *pcb, err_t
> err)
> +{
> +       struct nfs_conn_ctx *cctx = arg;
> +       int ret;
> +
> +       cctx->connected = true;
> +       ret = altcp_write(cctx->pcb, cctx->pb->payload, cctx->pb->len,
> TCP_WRITE_FLAG_COPY);
> +       tcp_output(cctx->pcb);
> +       pbuf_free(cctx->pb);
> +       cctx->pb = NULL;
> +
> +       return ret;
> +}
> +
> +void rpc_req_tcp(int rpc_prog, int rpc_proc, uint32_t *data, int datalen)
> +{
> +       struct nfs_conn_ctx *cctx;
> +       struct rpc_frag_t *fb;
> +       struct pbuf *pb;
> +       int pktlen;
> +       int sport;
> +       err_t err;
> +
> +       pb = pbuf_alloc(PBUF_TRANSPORT, sizeof(struct rpc_frag_t),
> PBUF_RAM);
> +       if (!pb) {
> +               debug("Failed to allocate pbuf to build RPC packet\n");
> +               return;
> +       }
> +
> +       fb = (struct rpc_frag_t *)(pb->payload);
> +
> +       rpc_req_common(rpc_prog, rpc_proc, data, datalen,
> +                      (uchar *)&fb->pkt, &pktlen, &sport);
> +
> +       /* Add fragment header */
> +       fb->frag = htonl(0x80000000 | pktlen);
> +       pktlen += 4;
> +
> +       pbuf_realloc(pb, (u16_t)pktlen);
> +
> +       if (rpc_prog == PROG_PORTMAP)
> +               cctx = &sess_ctx.conn_rpc;
> +       else if (rpc_prog == PROG_MOUNT)
> +               cctx = &sess_ctx.conn_nfs;
> +       else
> +               cctx = &sess_ctx.conn_dat;
> +
> +       if (cctx->connected) {
> +               err = altcp_write(cctx->pcb, pb->payload, pb->len,
> TCP_WRITE_FLAG_COPY);
> +               tcp_output(cctx->pcb);
> +               pbuf_free(pb);
> +       } else {
> +               err = altcp_connect(cctx->pcb, &sess_ctx.nfs_server,
> sport, nfs_tcp_connected);
> +               if (err == ERR_OK)
> +                       cctx->pb = pb;
> +       }
> +
> +       debug_cond((err != ERR_OK), "Failed to send TCP packet err =
> %d\n", err);
> +}
> +
> +void rpc_req_udp(int rpc_prog, int rpc_proc, uint32_t *data, int datalen)
>  {
>         struct pbuf *pb;
>         int pktlen;
> @@ -43,18 +121,53 @@ void rpc_req(int rpc_prog, int rpc_proc, uint32_t
> *data, int datalen)
>
>         pbuf_realloc(pb, (u16_t)pktlen);
>
> -       err = udp_sendto(sess_ctx.pcb, pb, &sess_ctx.nfs_server, sport);
> +       err = udp_sendto(sess_ctx.udp_pcb, pb, &sess_ctx.nfs_server,
> sport);
>         debug_cond((err != ERR_OK), "Failed to send UDP packet err =
> %d\n", err);
>         pbuf_free(pb);
>  }
>
> +void rpc_req(int rpc_prog, int rpc_proc, uint32_t *data, int datalen)
> +{
> +       if (sess_ctx.transport_tcp)
> +               rpc_req_tcp(rpc_prog, rpc_proc, data, datalen);
> +       else
> +               rpc_req_udp(rpc_prog, rpc_proc, data, datalen);
> +}
> +
>  void nfs_refresh_timeout(void)
>  {
>         timer_start = get_timer(0);
>  }
>
> -static void nfs_recv(void *arg, struct udp_pcb *pcb, struct pbuf *p,
> -                    const ip_addr_t *addr, u16_t port)
> +static err_t nfs_tcp_recv(void *arg, struct altcp_pcb *pcb, struct pbuf
> *p, err_t err)
> +{
> +       struct rpc_frag_t rpc_pkt_frag;
> +       int plen, ret;
> +
> +       if (!p)
> +               goto exit;
> +
> +       if (p->tot_len > sizeof(rpc_pkt_frag))
> +               goto exit;
> +
> +       plen = pbuf_copy_partial(p, &rpc_pkt_frag, sizeof(rpc_pkt_frag),
> 0);
> +
> +       ret = nfs_pkt_recv_nosend((unsigned char *)&rpc_pkt_frag.pkt,
> plen);
> +       altcp_recved(pcb, plen);
> +       if (ret)
> +               sess_ctx.send_ok = true;
> +
> +       /* ACK last transmission here */
> +       tcp_ack_now(pcb);
> +       tcp_output(pcb);
> +
> +exit:
> +       pbuf_free(p);
> +       return ERR_OK;
> +}
> +
> +static void nfs_udp_recv(void *arg, struct udp_pcb *pcb, struct pbuf *p,
> +                        const ip_addr_t *addr, u16_t port)
>  {
>         struct nfs_ctx *ctx = arg;
>         int plen;
> @@ -73,18 +186,88 @@ exitfree:
>         pbuf_free(p);
>  }
>
> +static int nfs_tcp_init(struct nfs_ctx *ctx)
> +{
> +       /* RPC / portmap connection */
> +       ctx->conn_rpc.connected = false;
> +       ctx->conn_rpc.pcb = altcp_new();
> +       if (!ctx->conn_rpc.pcb)
> +               return ERR_MEM;
> +
> +       altcp_arg(ctx->conn_rpc.pcb, &ctx->conn_rpc);
> +       altcp_recv(ctx->conn_rpc.pcb, nfs_tcp_recv);
> +
> +       /* NFS connection */
> +       ctx->conn_nfs.connected = false;
> +       ctx->conn_nfs.pcb = altcp_new();
> +       if (!ctx->conn_nfs.pcb)
> +               return ERR_MEM;
> +
> +       altcp_arg(ctx->conn_nfs.pcb, &ctx->conn_nfs);
> +       altcp_recv(ctx->conn_nfs.pcb, nfs_tcp_recv);
> +
> +       /* Data connection */
> +       ctx->conn_dat.connected = false;
> +       ctx->conn_dat.pcb = altcp_new();
> +       if (!ctx->conn_dat.pcb)
> +               return ERR_MEM;
> +
> +       altcp_arg(ctx->conn_dat.pcb, &ctx->conn_dat);
> +       altcp_recv(ctx->conn_dat.pcb, nfs_tcp_recv);
> +
> +       return 0;
> +}
> +
>  static int nfs_udp_init(struct nfs_ctx *ctx)
>  {
> -       ctx->pcb = udp_new();
> -       if (!ctx->pcb)
> +       ctx->udp_pcb = udp_new();
> +       if (!ctx->udp_pcb)
>                 return -ENOMEM;
>
> -       ctx->pcb->local_port = nfs_our_port;
> -       udp_recv(ctx->pcb, nfs_recv, ctx);
> +       ctx->udp_pcb->local_port = nfs_our_port;
> +       udp_recv(ctx->udp_pcb, nfs_udp_recv, ctx);
>
>         return 0;
>  }
>
> +static int nfs_init(struct nfs_ctx *ctx)
> +{
> +       sess_ctx.transport_tcp = (env_get_yesno("nfsservertcp") == 1);
> +
> +       if (sess_ctx.transport_tcp)
> +               return nfs_tcp_init(ctx);
> +       else
> +               return nfs_udp_init(ctx);
> +}
> +
> +static void nfs_tcp_deinit(struct nfs_conn_ctx *cctx)
> +{
> +       err_t ret;
> +
> +       if (!cctx->connected)
> +               return;
> +
> +       cctx->connected = false;
> +       ret = altcp_close(cctx->pcb);
> +       if (ret != ERR_OK)
> +               altcp_abort(cctx->pcb);
> +       if (cctx->pb)
> +               pbuf_free(cctx->pb);
> +       cctx->pcb = false;
> +}
> +
> +static void nfs_deinit(struct nfs_ctx *ctx)
> +{
> +       if (sess_ctx.transport_tcp) {
> +               nfs_tcp_deinit(&ctx->conn_dat);
> +               nfs_tcp_deinit(&ctx->conn_nfs);
> +               nfs_tcp_deinit(&ctx->conn_rpc);
> +       } else {
> +               udp_remove(ctx->udp_pcb);
> +               ctx->udp_pcb = NULL;
> +       }
> +}
> +
>  static int nfs_timeout_check(void)
>  {
>         if (get_timer(timer_start) < nfs_timeout)
> @@ -92,7 +275,8 @@ static int nfs_timeout_check(void)
>         if (++nfs_timeout_count < NFS_RETRY_COUNT) {
>                 puts("T ");
>                 timer_start = get_timer(0);
> -               nfs_send();
> +               if (!sess_ctx.transport_tcp)
> +                       nfs_send();
>                 return 0;
>         }
>
> @@ -133,7 +317,7 @@ static int nfs_loop(struct net_lwip_ctx *net, ulong
> addr, char *fname,
>         nfs_timeout_count = 0;
>         nfs_state = STATE_PRCLOOKUP_PROG_MOUNT_REQ;
>
> -       ret = nfs_udp_init(&sess_ctx);
> +       ret = nfs_init(&sess_ctx);
>         if (ret < 0) {
>                 debug("Failed to init network interface, aborting for
> error = %d\n", ret);
>                 return ret;
> @@ -143,11 +327,16 @@ static int nfs_loop(struct net_lwip_ctx *net, ulong
> addr, char *fname,
>
>         ip_addr_set(&sess_ctx.nfs_server, &srvip);
>
> -       nfs_send();
> +       sess_ctx.send_ok = true;
>
>         timer_start = get_timer(0);
>         do {
> +               if (sess_ctx.send_ok) {
> +                       sess_ctx.send_ok = false;
> +                       nfs_send();
> +               }
>                 net_lwip_poll();
> +
>                 if (net_state != NETLOOP_CONTINUE)
>                         break;
>                 if (ctrlc()) {
> @@ -160,8 +349,7 @@ static int nfs_loop(struct net_lwip_ctx *net, ulong
> addr, char *fname,
>         } while (true);
>         debug("%s: Loop exit at %lu\n", __func__, get_timer(0));
>
> -       udp_remove(sess_ctx.pcb);
> -       sess_ctx.pcb = NULL;
> +       nfs_deinit(&sess_ctx);
>
>         if (net_state == NETLOOP_SUCCESS) {
>                 ret = 0;
> diff --git a/net/nfs-common.c b/net/nfs-common.c
> index 4b66536a3fd..5cfd2a58edd 100644
> --- a/net/nfs-common.c
> +++ b/net/nfs-common.c
> @@ -36,6 +36,7 @@
>   * does not support NFSv3, we fall back to versions 2 or 1.
>   */
>
> +#include <env.h>
>  #ifdef CONFIG_SYS_DIRECT_FLASH_NFS
>  #include <flash.h>
>  #endif
> @@ -244,7 +245,7 @@ static void rpc_lookup_req(int prog, int ver)
>         data[2] = 0; data[3] = 0;       /* auth verifier */
>         data[4] = htonl(prog);
>         data[5] = htonl(ver);
> -       data[6] = htonl(17);    /* IP_UDP */
> +       data[6] = htonl((env_get_yesno("nfsservertcp") == 1) ? 6 : 17); /*
> 6:IP_TCP 17:IP_UDP */
>         data[7] = 0;
>         rpc_req(PROG_PORTMAP, PORTMAP_GETPORT, data, 8);
>  }
> --
> 2.53.0
>
>

--0000000000007e3a480661ad127b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Sat, 21 Nov =
2026 at 17:01, Marek Vasut &lt;<a href=3D"mailto:marek.vasut%2Brenesas@mail=
box.org">marek.vasut+renesas@mailbox.org</a>&gt; wrote:<br></div><blockquot=
e class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px s=
olid rgb(204,204,204);padding-left:1ex">Add support for NFS over TCP in add=
ition to NFS over UDP which is<br></blockquote><div><br></div><div>Dare I a=
sk the question if it makes sense just to consider going straight to NFSv4,=
 I think some distros are even removing v3 support these days.</div><div>=
=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0=
.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
long being disabled on most distributions. Introduce &quot;nfsservertcp&quo=
t;<br>
environment variable which must be set to 1 to select NFS over TCP<br>
instead of NFS over UDP to avoid breaking existing users.<br></blockquote><=
div><br></div><div>Isn&#39;t there a way to test to see if one works and fa=
lls back to the other variant, like a port check or something? It feels lik=
e this should be automatic.</div><div>=C2=A0</div><blockquote class=3D"gmai=
l_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,20=
4,204);padding-left:1ex">
The implementation adds parallel set of functions for handling the<br>
TCP streams that are established with the server -- portmap at port<br>
111, NFS and data connection as determined from the portmap. Unlike<br>
the UDP, each TCP stream has its own struct nfs_conn_ctx associated<br>
with it to track its state.<br></blockquote><div><br></div><div>Portmap goe=
s away with NFSv4 so that might be simplier?</div><div>=C2=A0</div><blockqu=
ote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px=
 solid rgb(204,204,204);padding-left:1ex">
The UDP functions are retained with minimum changes. Due to the<br>
nature of the two protocols, it is not easily possible to merge the<br>
two sets of functions into a common one, although where viable, the<br>
common code is factored out. The TCP variant of the send and receive<br>
handlers adds and removes a fragment header respectively.<br>
<br>
The network handling loop in nfs_loop() is slightly adjusted to<br>
cater for the TCP, which has to perform nfs_send() in this loop<br>
once a response was received, else the NFS state machine falls<br>
apart. The UDP does nfs_send() in its .recv callback instead and<br>
only invokes nfs_send() in nfs_loop() once to get the state machine<br>
going the first time.<br>
<br>
Signed-off-by: Marek Vasut &lt;<a href=3D"mailto:marek.vasut%2Brenesas@mail=
box.org" target=3D"_blank">marek.vasut+renesas@mailbox.org</a>&gt;<br>
---<br>
Cc: Andrew Goodbody &lt;<a href=3D"mailto:andrew.goodbody@linaro.org" targe=
t=3D"_blank">andrew.goodbody@linaro.org</a>&gt;<br>
Cc: James Hilliard &lt;<a href=3D"mailto:james.hilliard1@gmail.com" target=
=3D"_blank">james.hilliard1@gmail.com</a>&gt;<br>
Cc: Jerome Forissier &lt;<a href=3D"mailto:jerome.forissier@arm.com" target=
=3D"_blank">jerome.forissier@arm.com</a>&gt;<br>
Cc: Shahriyar Jalayeri &lt;<a href=3D"mailto:shahriyar@byteray.co.uk" targe=
t=3D"_blank">shahriyar@byteray.co.uk</a>&gt;<br>
Cc: Tom Rini &lt;<a href=3D"mailto:trini@konsulko.com" target=3D"_blank">tr=
ini@konsulko.com</a>&gt;<br>
Cc: <a href=3D"mailto:u-boot@lists.u-boot-project.org" target=3D"_blank">u-=
boot@lists.u-boot-project.org</a><br>
---<br>
=C2=A0net/lwip/nfs.c=C2=A0 =C2=A0| 218 ++++++++++++++++++++++++++++++++++++=
+++++++----<br>
=C2=A0net/nfs-common.c |=C2=A0 =C2=A03 +-<br>
=C2=A02 files changed, 205 insertions(+), 16 deletions(-)<br>
<br>
diff --git a/net/lwip/nfs.c b/net/lwip/nfs.c<br>
index b435403169a..7756c7852ec 100644<br>
--- a/net/lwip/nfs.c<br>
+++ b/net/lwip/nfs.c<br>
@@ -10,22 +10,100 @@<br>
=C2=A0#include &lt;time.h&gt;<br>
=C2=A0#include &lt;dm/device.h&gt;<br>
=C2=A0#include &lt;linux/kconfig.h&gt;<br>
+#include &lt;lwip/altcp.h&gt;<br>
+#include &lt;lwip/priv/tcp_priv.h&gt;<br>
=C2=A0#include &lt;lwip/timeouts.h&gt;<br>
=C2=A0#include &lt;lwip/udp.h&gt;<br>
=C2=A0#include &quot;../nfs-common.h&quot;<br>
<br>
=C2=A0static ulong timer_start;<br>
<br>
+struct rpc_frag_t {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0u32=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0frag;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct rpc_t=C2=A0 =C2=A0 pkt;<br>
+};<br>
+<br>
+struct nfs_conn_ctx {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct altcp_pcb=C2=A0 =C2=A0 =C2=A0 =C2=A0 *pc=
b;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct pbuf=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0*pb;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0bool=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 connected;<br>
+};<br>
+<br>
=C2=A0static struct nfs_ctx {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ip_addr_t nfs_server;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0struct udp_pcb *pcb;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct nfs_conn_ctx=C2=A0 =C2=A0 =C2=A0conn_rpc=
;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct nfs_conn_ctx=C2=A0 =C2=A0 =C2=A0conn_nfs=
;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct nfs_conn_ctx=C2=A0 =C2=A0 =C2=A0conn_dat=
;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct udp_pcb=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 *udp_pcb;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ip_addr_t=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0nfs_server;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0bool=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 send_ok;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0bool=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 transport_tcp;<br>
=C2=A0} sess_ctx;<br>
<br>
=C2=A0/********************************************************************=
******<br>
=C2=A0 * RPC_LOOKUP - Lookup RPC Port numbers<br>
=C2=A0 ********************************************************************=
******<br>
=C2=A0 */<br>
-void rpc_req(int rpc_prog, int rpc_proc, uint32_t *data, int datalen)<br>
+static err_t nfs_tcp_connected(void *arg, struct altcp_pcb *pcb, err_t err=
)<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct nfs_conn_ctx *cctx =3D arg;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0int ret;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0cctx-&gt;connected =3D true;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D altcp_write(cctx-&gt;pcb, cctx-&gt;pb-&=
gt;payload, cctx-&gt;pb-&gt;len, TCP_WRITE_FLAG_COPY);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0tcp_output(cctx-&gt;pcb);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0pbuf_free(cctx-&gt;pb);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0cctx-&gt;pb =3D NULL;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return ret;<br>
+}<br>
+<br>
+void rpc_req_tcp(int rpc_prog, int rpc_proc, uint32_t *data, int datalen)<=
br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct nfs_conn_ctx *cctx;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct rpc_frag_t *fb;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct pbuf *pb;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0int pktlen;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0int sport;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0err_t err;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0pb =3D pbuf_alloc(PBUF_TRANSPORT, sizeof(struct=
 rpc_frag_t), PBUF_RAM);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!pb) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0debug(&quot;Failed =
to allocate pbuf to build RPC packet\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0fb =3D (struct rpc_frag_t *)(pb-&gt;payload);<b=
r>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0rpc_req_common(rpc_prog, rpc_proc, data, datale=
n,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 (uchar *)&amp;fb-&gt;pkt, &amp;pktlen, &amp;sport);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Add fragment header */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0fb-&gt;frag =3D htonl(0x80000000 | pktlen);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0pktlen +=3D 4;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0pbuf_realloc(pb, (u16_t)pktlen);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (rpc_prog =3D=3D PROG_PORTMAP)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cctx =3D &amp;sess_=
ctx.conn_rpc;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0else if (rpc_prog =3D=3D PROG_MOUNT)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cctx =3D &amp;sess_=
ctx.conn_nfs;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cctx =3D &amp;sess_=
ctx.conn_dat;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (cctx-&gt;connected) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D altcp_write=
(cctx-&gt;pcb, pb-&gt;payload, pb-&gt;len, TCP_WRITE_FLAG_COPY);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0tcp_output(cctx-&gt=
;pcb);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pbuf_free(pb);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0} else {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D altcp_conne=
ct(cctx-&gt;pcb, &amp;sess_ctx.nfs_server, sport, nfs_tcp_connected);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err =3D=3D ERR_=
OK)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0cctx-&gt;pb =3D pb;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0debug_cond((err !=3D ERR_OK), &quot;Failed to s=
end TCP packet err =3D %d\n&quot;, err);<br>
+}<br>
+<br>
+void rpc_req_udp(int rpc_prog, int rpc_proc, uint32_t *data, int datalen)<=
br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct pbuf *pb;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 int pktlen;<br>
@@ -43,18 +121,53 @@ void rpc_req(int rpc_prog, int rpc_proc, uint32_t *dat=
a, int datalen)<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 pbuf_realloc(pb, (u16_t)pktlen);<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D udp_sendto(sess_ctx.pcb, pb, &amp;sess_=
ctx.nfs_server, sport);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D udp_sendto(sess_ctx.udp_pcb, pb, &amp;s=
ess_ctx.nfs_server, sport);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 debug_cond((err !=3D ERR_OK), &quot;Failed to s=
end UDP packet err =3D %d\n&quot;, err);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 pbuf_free(pb);<br>
=C2=A0}<br>
<br>
+void rpc_req(int rpc_prog, int rpc_proc, uint32_t *data, int datalen)<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (sess_ctx.transport_tcp)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0rpc_req_tcp(rpc_pro=
g, rpc_proc, data, datalen);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0rpc_req_udp(rpc_pro=
g, rpc_proc, data, datalen);<br>
+}<br>
+<br>
=C2=A0void nfs_refresh_timeout(void)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 timer_start =3D get_timer(0);<br>
=C2=A0}<br>
<br>
-static void nfs_recv(void *arg, struct udp_pcb *pcb, struct pbuf *p,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 cons=
t ip_addr_t *addr, u16_t port)<br>
+static err_t nfs_tcp_recv(void *arg, struct altcp_pcb *pcb, struct pbuf *p=
, err_t err)<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct rpc_frag_t rpc_pkt_frag;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0int plen, ret;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!p)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto exit;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (p-&gt;tot_len &gt; sizeof(rpc_pkt_frag))<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto exit;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0plen =3D pbuf_copy_partial(p, &amp;rpc_pkt_frag=
, sizeof(rpc_pkt_frag), 0);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D nfs_pkt_recv_nosend((unsigned char *)&a=
mp;rpc_pkt_frag.pkt, plen);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0altcp_recved(pcb, plen);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (ret)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sess_ctx.send_ok =
=3D true;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* ACK last transmission here */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0tcp_ack_now(pcb);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0tcp_output(pcb);<br>
+<br>
+exit:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0pbuf_free(p);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return ERR_OK;<br>
+}<br>
+<br>
+static void nfs_udp_recv(void *arg, struct udp_pcb *pcb, struct pbuf *p,<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 const ip_addr_t *addr, u16_t port)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct nfs_ctx *ctx =3D arg;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 int plen;<br>
@@ -73,18 +186,88 @@ exitfree:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 pbuf_free(p);<br>
=C2=A0}<br>
<br>
+static int nfs_tcp_init(struct nfs_ctx *ctx)<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* RPC / portmap connection */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ctx-&gt;conn_rpc.connected =3D false;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ctx-&gt;conn_rpc.pcb =3D altcp_new();<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!ctx-&gt;conn_rpc.pcb)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return ERR_MEM;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0altcp_arg(ctx-&gt;conn_rpc.pcb, &amp;ctx-&gt;co=
nn_rpc);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0altcp_recv(ctx-&gt;conn_rpc.pcb, nfs_tcp_recv);=
<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* NFS connection */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ctx-&gt;conn_nfs.connected =3D false;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ctx-&gt;conn_nfs.pcb =3D altcp_new();<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!ctx-&gt;conn_nfs.pcb)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return ERR_MEM;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0altcp_arg(ctx-&gt;conn_nfs.pcb, &amp;ctx-&gt;co=
nn_nfs);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0altcp_recv(ctx-&gt;conn_nfs.pcb, nfs_tcp_recv);=
<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Data connection */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ctx-&gt;conn_dat.connected =3D false;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ctx-&gt;conn_dat.pcb =3D altcp_new();<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!ctx-&gt;conn_dat.pcb)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return ERR_MEM;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0altcp_arg(ctx-&gt;conn_dat.pcb, &amp;ctx-&gt;co=
nn_dat);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0altcp_recv(ctx-&gt;conn_dat.pcb, nfs_tcp_recv);=
<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+}<br>
+<br>
=C2=A0static int nfs_udp_init(struct nfs_ctx *ctx)<br>
=C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ctx-&gt;pcb =3D udp_new();<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!ctx-&gt;pcb)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ctx-&gt;udp_pcb =3D udp_new();<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!ctx-&gt;udp_pcb)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -ENOMEM;<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ctx-&gt;pcb-&gt;local_port =3D nfs_our_port;<br=
>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0udp_recv(ctx-&gt;pcb, nfs_recv, ctx);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ctx-&gt;udp_pcb-&gt;local_port =3D nfs_our_port=
;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0udp_recv(ctx-&gt;udp_pcb, nfs_udp_recv, ctx);<b=
r>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
=C2=A0}<br>
<br>
+static int nfs_init(struct nfs_ctx *ctx)<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0sess_ctx.transport_tcp =3D (env_get_yesno(&quot=
;nfsservertcp&quot;) =3D=3D 1);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (sess_ctx.transport_tcp)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return nfs_tcp_init=
(ctx);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return nfs_udp_init=
(ctx);<br>
+}<br>
+<br>
+static void nfs_tcp_deinit(struct nfs_conn_ctx *cctx)<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0err_t ret;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!cctx-&gt;connected)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0cctx-&gt;connected =3D false;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D altcp_close(cctx-&gt;pcb);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (ret !=3D ERR_OK)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0altcp_abort(cctx-&g=
t;pcb);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (cctx-&gt;pb)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pbuf_free(cctx-&gt;=
pb);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0cctx-&gt;pcb =3D false;<br>
+}<br>
+<br>
+static void nfs_deinit(struct nfs_ctx *ctx)<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (sess_ctx.transport_tcp) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0nfs_tcp_deinit(&amp=
;ctx-&gt;conn_dat);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0nfs_tcp_deinit(&amp=
;ctx-&gt;conn_nfs);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0nfs_tcp_deinit(&amp=
;ctx-&gt;conn_rpc);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0} else {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0udp_remove(ctx-&gt;=
udp_pcb);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ctx-&gt;udp_pcb =3D=
 NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+}<br>
+<br>
=C2=A0static int nfs_timeout_check(void)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (get_timer(timer_start) &lt; nfs_timeout)<br=
>
@@ -92,7 +275,8 @@ static int nfs_timeout_check(void)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (++nfs_timeout_count &lt; NFS_RETRY_COUNT) {=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 puts(&quot;T &quot;=
);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 timer_start =3D get=
_timer(0);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0nfs_send();<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!sess_ctx.trans=
port_tcp)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0nfs_send();<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
@@ -133,7 +317,7 @@ static int nfs_loop(struct net_lwip_ctx *net, ulong add=
r, char *fname,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 nfs_timeout_count =3D 0;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 nfs_state =3D STATE_PRCLOOKUP_PROG_MOUNT_REQ;<b=
r>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D nfs_udp_init(&amp;sess_ctx);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D nfs_init(&amp;sess_ctx);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (ret &lt; 0) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 debug(&quot;Failed =
to init network interface, aborting for error =3D %d\n&quot;, ret);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return ret;<br>
@@ -143,11 +327,16 @@ static int nfs_loop(struct net_lwip_ctx *net, ulong a=
ddr, char *fname,<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 ip_addr_set(&amp;sess_ctx.nfs_server, &amp;srvi=
p);<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0nfs_send();<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0sess_ctx.send_ok =3D true;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 timer_start =3D get_timer(0);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 do {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (sess_ctx.send_o=
k) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0sess_ctx.send_ok =3D false;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0nfs_send();<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 net_lwip_poll();<br=
>
+<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (net_state !=3D =
NETLOOP_CONTINUE)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 break;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (ctrlc()) {<br>
@@ -160,8 +349,7 @@ static int nfs_loop(struct net_lwip_ctx *net, ulong add=
r, char *fname,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 } while (true);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 debug(&quot;%s: Loop exit at %lu\n&quot;, __fun=
c__, get_timer(0));<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0udp_remove(sess_ctx.pcb);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0sess_ctx.pcb =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0nfs_deinit(&amp;sess_ctx);<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (net_state =3D=3D NETLOOP_SUCCESS) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ret =3D 0;<br>
diff --git a/net/nfs-common.c b/net/nfs-common.c<br>
index 4b66536a3fd..5cfd2a58edd 100644<br>
--- a/net/nfs-common.c<br>
+++ b/net/nfs-common.c<br>
@@ -36,6 +36,7 @@<br>
=C2=A0 * does not support NFSv3, we fall back to versions 2 or 1.<br>
=C2=A0 */<br>
<br>
+#include &lt;env.h&gt;<br>
=C2=A0#ifdef CONFIG_SYS_DIRECT_FLASH_NFS<br>
=C2=A0#include &lt;flash.h&gt;<br>
=C2=A0#endif<br>
@@ -244,7 +245,7 @@ static void rpc_lookup_req(int prog, int ver)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 data[2] =3D 0; data[3] =3D 0;=C2=A0 =C2=A0 =C2=
=A0 =C2=A0/* auth verifier */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 data[4] =3D htonl(prog);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 data[5] =3D htonl(ver);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0data[6] =3D htonl(17);=C2=A0 =C2=A0 /* IP_UDP *=
/<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0data[6] =3D htonl((env_get_yesno(&quot;nfsserve=
rtcp&quot;) =3D=3D 1) ? 6 : 17); /* 6:IP_TCP 17:IP_UDP */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 data[7] =3D 0;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 rpc_req(PROG_PORTMAP, PORTMAP_GETPORT, data, 8)=
;<br>
=C2=A0}<br>
-- <br>
2.53.0<br>
<br>
</blockquote></div></div>

--0000000000007e3a480661ad127b--
